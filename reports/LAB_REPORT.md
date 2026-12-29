# Lab: weekly hill-climb

_Generated 2026-12-29T12:49:08Z by `panthera-mvp lab run`. Do not edit._

> Exploratory lab: selected on past data, not verdict-eligible; ~17,800 straight bets are needed to confirm a +2% ROI, so most weeks correctly end in no change.

Straight bets, $100 flat = 1 unit, best-available price. Search space, guards and the evaluator contract: `docs/lab/PROGRAM.md`.

## ncaaf (college)

Evaluator `lab_eval_v1`. Champion `e050ea59da`, effective from 2026-11-09 (initial).

Challengers evaluated so far: 64. To be promoted, a challenger needs at least 100 graded training bets; at least 30 games where the challenger differs from the champion; a paired z >= 2.96 (floor 2.0, raised by the multiple-testing penalty) that still holds with its single best game removed; and a holdout (the newest 3 weeks) where it is strictly better than the champion in mean profit per game where either bets, with at least one differing game. With fewer than 50 graded training games the run records `insufficient_data`. Details: `docs/lab/PROGRAM.md`.

**Replayed since 2026-11-09:** 51 graded bets, -7.58 units, ROI -14.9% per bet. Selected on past data; replayed from the logged features, not a live ticket.

| Parameter | Value |
|---|---|
| `bet_limits.skip_day_after_loss` | False |
| `legs.min_signals` | 1 |
| `min_lead_minutes` | 15 |
| `signals.letdown.enabled` | False |
| `signals.letdown.max_rank` | 25 |
| `signals.letdown.min_fav_points` | 10.0 |
| `signals.line_move_spread.enabled` | False |
| `signals.line_move_spread.min_points` | 1.5 |
| `signals.line_move_total.enabled` | False |
| `signals.line_move_total.min_points` | 2.0 |
| `signals.look_ahead.enabled` | False |
| `signals.look_ahead.max_rank` | 25 |
| `signals.look_ahead.min_fav_points` | 10.0 |
| `signals.sp_plus_edge.enabled` | True |
| `signals.sp_plus_edge.min_edge_points` | 4.0 |
| `signals.weather_wind_under.enabled` | True |
| `signals.weather_wind_under.min_wind_mph` | 15.0 |
| `ticket.max_bets_per_day` | 6 |
| `ticket.max_price_american` | -115 |
| `ticket.rank_by` | strength |

### Last 12 runs

| Run (UTC) | Week | Decision | Change tested | n | Challenger z (needed) | Why |
|---|---|---|---|---|---|---|
| 2026-12-29T12:49:08Z | 2026-W53 | insufficient_data | `signals.line_move_spread.enabled` 0.0 -> 1.0 | 44 | 1.55 (2.88) | no challenger has min_bets=100 graded bets and min_diff_bets=30 games that differ from the champion in training (highest z 1.55 on 44 bets, 31 differing, signals.line_move_spread.enabled False -> True) |
| 2026-12-22T12:49:02Z | 2026-W52 | insufficient_data | `signals.line_move_spread.enabled` 0.0 -> 1.0 | 39 | 1.45 (2.78) | no challenger has min_bets=100 graded bets and min_diff_bets=30 games that differ from the champion in training (highest z 1.45 on 39 bets, 28 differing, signals.line_move_spread.enabled False -> True) |
| 2026-12-15T12:53:58Z | 2026-W51 | insufficient_data | `signals.look_ahead.enabled` 0.0 -> 1.0 | 26 | 2.42 (2.63) | no challenger has min_bets=100 graded bets and min_diff_bets=30 games that differ from the champion in training (highest z 2.42 on 26 bets, 5 differing, signals.look_ahead.enabled False -> True) |
| 2026-12-08T12:49:34Z | 2026-W50 | insufficient_data | `ticket.max_price_american` -115.0 -> -110.0 | 11 | 1.00 (2.35) | no challenger has min_bets=100 graded bets and min_diff_bets=30 games that differ from the champion in training (highest z 1 on 11 bets, 1 differing, ticket.max_price_american -115 -> -110) |
| 2026-12-01T12:58:03Z | 2026-W49 | insufficient_data | - | 0 | - (-) | 0 graded training games, need 50 (holdout is the newest 3 weeks) |
| 2026-11-24T12:49:34Z | 2026-W48 | insufficient_data | - | 0 | - (-) | 0 graded training games, need 50 (holdout is the newest 3 weeks) |
| 2026-11-17T12:49:42Z | 2026-W47 | insufficient_data | - | 0 | - (-) | 0 graded training games, need 50 (holdout is the newest 3 weeks) |
| 2026-11-09T23:20:18Z | 2026-W46 | insufficient_data | - | 0 | - (-) | no feature rows logged yet |
| 2026-11-09T22:55:30Z | 2026-W46 | insufficient_data | - | 0 | - (-) | no feature rows logged yet |
