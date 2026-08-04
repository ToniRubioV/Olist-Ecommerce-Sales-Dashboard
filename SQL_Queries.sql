USE ecommerse;
SHOW TABLES;
SELECT *
FROM olist_order_payments_dataset
LIMIT 5;
SELECT 
    ROUND(SUM(payment_value),2) AS total_sales
FROM olist_order_payments_dataset;
SELECT 
    COUNT(DISTINCT order_id) AS total_orders
FROM olist_orders_dataset;
SELECT 
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM olist_customers_dataset;
SELECT 
    order_status,
    COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;
SELECT 
    payment_type,
    ROUND(SUM(payment_value),2) AS total_sales
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_sales DESC;
SELECT 
    c.customer_unique_id,
    ROUND(SUM(p.payment_value),2) AS total_spent
FROM olist_customers_dataset c
JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
JOIN olist_order_payments_dataset p
    ON o.order_id = p.order_id
GROUP BY c.customer_unique_id
ORDER BY total_spent DESC
LIMIT 10;
SELECT 
    YEAR(order_purchase_timestamp) AS year,
    MONTH(order_purchase_timestamp) AS month,
    ROUND(SUM(payment_value),2) AS total_sales
FROM olist_orders_dataset o
JOIN olist_order_payments_dataset p
    ON o.order_id = p.order_id
GROUP BY year, month
ORDER BY year, month;
SELECT 
    ROUND(AVG(payment_value),2) AS avg_ticket
FROM olist_order_payments_dataset;
SELECT 
    c.customer_state,
    ROUND(SUM(p.payment_value),2) AS total_sales
FROM olist_customers_dataset c
JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
JOIN olist_order_payments_dataset p
    ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY total_sales DESC;
SELECT 
    c.customer_state,
    ROUND(SUM(p.payment_value),2) AS total_sales
FROM olist_customers_dataset c
JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
JOIN olist_order_payments_dataset p
    ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY total_sales DESC;