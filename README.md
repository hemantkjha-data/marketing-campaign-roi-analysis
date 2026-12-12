# Marketing Campaign ROI Analysis
> Which ad channels actually make money? ROAS, CPA and funnel analysis for 18 campaigns across 6 channels (SQL).

## Overview
A full year of campaign data (2025, 216 campaign-months) is compared across Google, Meta, Email, Influencer, SEO/Content and WhatsApp. The analysis separates *efficient* channels from *scalable* ones, flags loss-making campaign-months, and tracks whether Meta efficiency drifts over time.

## Business Questions
1. What is the ROAS and CPA of each channel?
2. Which campaigns drive revenue, and which lose money month after month?
3. How do CTR, CVR and CPC compare across channels?
4. Is any channel getting less efficient over time?

## Dataset
Simulated dataset generated for portfolio purposes (`data/campaigns.csv`, 216 rows): month, channel, campaign, impressions, clicks, spend (INR), conversions, revenue (INR). Rates are calibrated to typical Indian D2C benchmarks — not real company data.

## Tools Used
SQLite (SQL), Python (stdlib query runner), HTML + Chart.js dashboard.

## Key Findings
- Blended ROAS is **2.25x** on ₹0.97 Cr spend generating ₹2.19 Cr revenue across 18 campaigns in 2025.
- **SEO / Content** is the most efficient channel at 145.25x ROAS, but check its scale — efficiency and volume rarely peak together.
- **Influencer Marketing** returns only 0.33x ROAS; Q4 lists its loss-making campaign-months as pause/fix candidates.
- Email and WhatsApp typically show high ROAS on small budgets — the growth question is how far spend can scale before CPA rises (see monthly trend).
- Festive months (Oct–Nov) spike revenue; budget should be reserved in advance instead of reacting to the spike.

## SQL Approach
- Channel ROAS/CPA ranking (Q1)
- Monthly spend vs revenue trend (Q2)
- Top campaigns by revenue (Q3)
- Loss-making campaign-months (ROAS < 1) (Q4)
- Meta Ads ROAS drift by month (Q5)
- CTR / CVR / CPC funnel by channel (Q6)

## Repository Structure
- `README.md` — this file
- `data/campaigns.csv` — 216 campaign-months
- `data/data.db` — SQLite database
- `sql/queries.sql` — 6 analysis queries
- `sql/run_queries.py` — stdlib query runner
- `dashboard/index.html` — interactive dashboard
- `dashboard/agg_data.json` — dashboard aggregates

## How to Run
From the repo root: `python3 sql/run_queries.py`, or open `dashboard/index.html`.

## Recommendations
1. Shift budget gradually toward SEO / Content while monitoring CPA weekly as spend scales.
2. Cap or restructure Influencer Marketing — pause the Q4 loss-making campaigns first.
3. Reserve festive-quarter (Oct–Nov) budget in advance; demand spikes faster than teams react.
