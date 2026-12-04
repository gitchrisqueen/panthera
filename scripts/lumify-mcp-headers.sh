#!/usr/bin/env bash
# headersHelper for the Lumify MCP server (https://lumify.ai/mcp).
# Claude Code runs this when it connects and reads one JSON object of HTTP headers from stdout.
# The key is never written to a config file. It comes from LUMIFY_API_KEY in the environment, then
# from 1Password through agent-secret (item "Lumify", field API_KEY).
# Output is exactly one JSON line on success. On any failure: nothing on stdout, one fixed line on
# stderr (never the key), exit 1.
set -euo pipefail

key="${LUMIFY_API_KEY:-}"
if [ -z "${key}" ]; then
  AS="$(command -v agent-secret || true)"
  [ -n "${AS}" ] || AS="${HOME}/.local/bin/agent-secret"
  [ -x "${AS}" ] || { echo "lumify-mcp-headers: no key and no agent-secret on this host" >&2; exit 1; }
  key="$(timeout 8 "${AS}" get "Lumify" API_KEY 2>/dev/null)" \
    || { echo "lumify-mcp-headers: agent-secret could not return the key" >&2; exit 1; }
fi

# Only a plain token is sent: a quote, newline or notice text must never become a header value
# or break the JSON below.
re='^[A-Za-z0-9._~+/=-]{16,}$'
[[ ${key} =~ ${re} ]] || { echo "lumify-mcp-headers: key has unexpected shape" >&2; exit 1; }

printf '{"Authorization":"Bearer %s"}\n' "${key}"
