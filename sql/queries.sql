-- Q1: ROAS and CPA by channel
SELECT channel, SUM(spend_inr) AS spend_inr, SUM(revenue_inr) AS revenue_inr,
       ROUND(1.0*SUM(revenue_inr)/SUM(spend_inr),2) AS roas,
       SUM(conversions) AS conversions,
       ROUND(1.0*SUM(spend_inr)/SUM(conversions)) AS cpa_inr
FROM campaigns GROUP BY channel ORDER BY roas DESC;
-- Q2: Monthly spend, revenue and ROAS
SELECT month, SUM(spend_inr) AS spend_inr, SUM(revenue_inr) AS revenue_inr,
       ROUND(1.0*SUM(revenue_inr)/SUM(spend_inr),2) AS roas
FROM campaigns GROUP BY month ORDER BY month;
-- Q3: Top campaigns by revenue
SELECT campaign_name, channel, SUM(spend_inr) AS spend_inr, SUM(revenue_inr) AS revenue_inr,
       SUM(conversions) AS conversions
FROM campaigns GROUP BY campaign_name, channel ORDER BY revenue_inr DESC LIMIT 10;
-- Q4: Loss-making months (ROAS below 1) — candidates to pause or fix
SELECT campaign_name, month, spend_inr, revenue_inr,
       ROUND(1.0*revenue_inr/spend_inr,2) AS roas
FROM campaigns WHERE revenue_inr < spend_inr ORDER BY spend_inr DESC LIMIT 15;
-- Q5: Meta Ads monthly ROAS trend (efficiency drift check)
SELECT month, ROUND(1.0*SUM(revenue_inr)/SUM(spend_inr),2) AS roas,
       SUM(spend_inr) AS spend_inr
FROM campaigns WHERE channel = 'Meta Ads' GROUP BY month ORDER BY month;
-- Q6: Funnel rates by channel (CTR and conversion rate)
SELECT channel, ROUND(100.0*SUM(clicks)/SUM(impressions),2) AS ctr_pct,
       ROUND(100.0*SUM(conversions)/SUM(clicks),2) AS cvr_pct,
       ROUND(1.0*SUM(spend_inr)/SUM(clicks)) AS cpc_inr
FROM campaigns GROUP BY channel ORDER BY ctr_pct DESC;