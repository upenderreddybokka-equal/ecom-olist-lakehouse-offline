CREATE OR REPLACE TABLE g_daily_sales AS
SELECT o.order_date,
       SUM(i.price)                 AS gross_sales,
       SUM(i.freight_value)         AS shipping,
       COUNT(DISTINCT o.order_id)   AS orders,
       COUNT(DISTINCT o.customer_id) AS customers,
       ROUND( SUM(i.price) / NULLIF(COUNT(DISTINCT o.order_id),0), 2) AS AOV
FROM s_order_items i
JOIN s_orders o USING(order_id)
GROUP BY o.order_date;

CREATE OR REPLACE TABLE g_product_perf AS
SELECT i.product_id,
       FIRST(p.product_category_name) AS category,
       SUM(i.price)                   AS revenue,
       COUNT(*)                       AS units,
       COUNT(DISTINCT i.order_id)     AS orders,
       ROUND(SUM(i.price)/NULLIF(COUNT(*),0),2) AS avg_selling_price
FROM s_order_items i
LEFT JOIN s_products p USING(product_id)
GROUP BY i.product_id;

CREATE OR REPLACE TABLE g_customer_360 AS
WITH base AS (
  SELECT o.customer_id,
         MAX(o.order_date) AS last_purchase,
         COUNT(DISTINCT o.order_id) AS frequency,
         SUM(i.price) AS monetary
  FROM s_orders o JOIN s_order_items i USING(order_id)
  GROUP BY o.customer_id
)
SELECT customer_id,
       datediff(current_date(), last_purchase) AS recency_days,
       frequency,
       monetary
FROM base;