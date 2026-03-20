SELECT * FROM `emerald-handler-489713-b6.sql_practice.customer funnel ` LIMIT 1000

---Define Sales funnel and its different stages---

WITH funnel_stages AS (

    SELECT
      COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END) AS stage_1_views,
      COUNT(DISTINCT CASE WHEN event_type = 'add_to_cart' THEN user_id END) AS stage_2_cart,
      COUNT(DISTINCT CASE WHEN event_type = 'checkout_start' THEN user_id END) AS stage_3_checkout,
      COUNT(DISTINCT CASE WHEN event_type = 'payment_info' THEN user_id END) AS stage_4_payment,
      COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) AS stage_5_purchase
    FROM `emerald-handler-489713-b6.sql_practice.customer funnel `
  
)

SELECT * FROM funnel_stages

---Conversion rates through the funnel---

WITH funnel_stages AS (
    SELECT
      COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END) AS stage_1_views,
      COUNT(DISTINCT CASE WHEN event_type = 'add_to_cart' THEN user_id END) AS stage_2_cart,
      COUNT(DISTINCT CASE WHEN event_type = 'checkout_start' THEN user_id END) AS stage_3_checkout,
      COUNT(DISTINCT CASE WHEN event_type = 'payment_info' THEN user_id END) AS stage_4_payment,
      COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) AS stage_5_purchase
    FROM `emerald-handler-489713-b6.sql_practice.customer funnel `
)
SELECT 
  stage_1_views,
  stage_2_cart,
  ROUND(stage_2_cart * 100.0 / stage_1_views, 2) AS view_to_cart_rate,

  stage_3_checkout,
  ROUND(stage_3_checkout * 100.0 / stage_2_cart, 2) AS cart_to_checkout_rate,

  stage_4_payment,
  ROUND(stage_4_payment * 100.0 / stage_3_checkout, 2) AS checkout_to_payment_rate,

  stage_5_purchase,
  ROUND(stage_5_purchase * 100.0 / stage_4_payment, 2) AS payment_to_purchase_rate,

  ROUND(stage_5_purchase * 100.0 / stage_1_views, 2) AS overall_conversion_rate

FROM funnel_stages



---traffic source funnel---


WITH source_funnel AS (
    SELECT
      traffic_source,
      COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END) AS views,
      COUNT(DISTINCT CASE WHEN event_type = 'add_to_cart' THEN user_id END) AS cart,
      COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) AS purchase

    FROM `emerald-handler-489713-b6.sql_practice.customer funnel `
    GROUP BY traffic_source
)

---SELECT * FROM source_funnel


SELECT 
traffic_source,
views,
cart,
purchase,
ROUND(cart * 100 /views) AS cart_converion_rate,
ROUND(purchase * 100 / views) AS purchase_conversion_rate,
ROUND(purchase * 100 / cart) AS cart_to_purchase_conversion_rate,

FROM source_funnel
ORDER BY purchase DESC



---time to conversion analysis



WITH  user_journey AS(
    SELECT
      user_id,
      MIN(CASE WHEN event_type = 'page_view' THEN event_date END) AS view_time,
      MIN(CASE WHEN event_type = 'add_to_cart' THEN event_date END) AS cart_time,
      MIN(CASE WHEN event_type = 'purchase' THEN event_date END) AS purchase_time

    FROM `emerald-handler-489713-b6.sql_practice.customer funnel `
    GROUP BY user_id
    HAVING MIN(CASE WHEN event_type = 'purchase' THEN event_date END) IS NOT NULL

)

---SELECT * FROM user_journey


SELECT

  COUNT(*) AS converted_users,
  ROUND(AVG(TIMESTAMP_DIFF(cart_time, view_time, MINUTE)),2) AS avg_view_to_cart_minutes,
  ROUND(AVG(TIMESTAMP_DIFF(purchase_time, cart_time,MINUTE)),2) AS avg_cart_to_purchase_minutes,
  ROUND(AVG(TIMESTAMP_DIFF(purchase_time,view_time, MINUTE)),2) AS avg_total_journey_minutes

  FROM user_journey


--- revenue funnel analysis 


WITH funnel_revenue AS(
    SELECT
      COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END) AS total_visitors,
      COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) AS total_buyers,
      COUNT (CASE WHEN event_type = 'purchase' THEN 1 END) AS total_orders,
      SUM(CASE WHEN event_type = 'purchase' THEN amount END) AS total_revenue,

    FROM `emerald-handler-489713-b6.sql_practice.customer funnel `

)

SELECT 
  total_visitors,
  total_buyers,
  total_orders,
  total_revenue,
  total_revenue / total_orders AS avg_order_value,
  total_revenue / total_buyers AS revenue_per_buyer,
  total_revenue / total_visitors AS revenue_per_visitor,

FROM funnel_revenue


