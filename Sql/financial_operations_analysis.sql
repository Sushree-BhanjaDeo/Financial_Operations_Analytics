-- =========================================
-- Financial Operations Analytics
-- Dataset: Brazilian E-Commerce (Olist)
-- Tool: MySQL
-- =========================================

-- 1. Total Orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- 2. Order Status Distribution
SELECT order_status, COUNT(*) AS order_count
FROM orders
GROUP BY order_status;

-- 3. Delivered Orders
SELECT COUNT(*) AS delivered_orders
FROM orders
WHERE order_status = 'delivered';

-- 4. Cancelled Orders
SELECT COUNT(*) AS cancelled_orders
FROM orders
WHERE order_status = 'canceled';

-- 5. Late Deliveries
SELECT COUNT(*) AS late_deliveries
FROM orders
WHERE order_delivered_customer_date > order_estimated_delivery_date;

-- 6. Total Revenue
SELECT ROUND(SUM(price), 2) AS total_revenue
FROM orders
WHERE order_status = 'delivered';

-- 7. Average Order Value (AOV)
SELECT ROUND(SUM(price)/COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM orders
WHERE order_status = 'delivered';

-- 8. Monthly Revenue Trend
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS month,
    ROUND(SUM(price), 2) AS monthly_revenue
FROM orders
WHERE order_status = 'delivered'
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
ORDER BY month;

-- 9. Average Delivery Delay
SELECT
    ROUND(AVG(DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date)),2)
    AS avg_delivery_delay_days
FROM orders
WHERE order_status='delivered'
AND order_delivered_customer_date IS NOT NULL;