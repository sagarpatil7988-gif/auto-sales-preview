-- Auto Sales Analytics: starter validation queries
-- Import the CSV into a table named auto_sales.

-- 1. Row count and distinct orders
SELECT COUNT(*) AS order_line_rows,
       COUNT(DISTINCT ORDERNUMBER) AS distinct_orders,
       COUNT(DISTINCT CUSTOMERNAME) AS distinct_customers
FROM auto_sales;

-- 2. Duplicate order-line keys
SELECT ORDERNUMBER, ORDERLINENUMBER, COUNT(*) AS key_count
FROM auto_sales
GROUP BY ORDERNUMBER, ORDERLINENUMBER
HAVING COUNT(*) > 1;

-- 3. Sales by order status (sales value is not automatically recognised revenue)
SELECT STATUS,
       COUNT(*) AS order_lines,
       COUNT(DISTINCT ORDERNUMBER) AS distinct_orders,
       SUM(SALES) AS recorded_sales_value
FROM auto_sales
GROUP BY STATUS
ORDER BY recorded_sales_value DESC;

-- 4. Product-line performance
SELECT PRODUCTLINE,
       SUM(QUANTITYORDERED) AS quantity_ordered,
       SUM(SALES) AS recorded_sales_value
FROM auto_sales
GROUP BY PRODUCTLINE
ORDER BY recorded_sales_value DESC;
