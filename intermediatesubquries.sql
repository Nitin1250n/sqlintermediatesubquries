-- 1. Find all orders whose amount is greater than the average order amount.
SELECT *
FROM ecommerce.orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM ecommerce.orders
);
-- 2. Find the second-highest order amount using a subquery.
SELECT MAX(total_amount) AS second_highest_amount
FROM ecommerce.orders
WHERE total_amount < (
    SELECT MAX(total_amount)
    FROM ecommerce.orders
);
-- 3. Find customers whose total spending is greater than the average spending of all customers.
SELECT customer_id,
       SUM(total_amount) AS total_spending
FROM ecommerce.orders
GROUP BY customer_id
HAVING SUM(total_amount) > (
    SELECT AVG(total_spending)
    FROM (
        SELECT SUM(total_amount) AS total_spending
        FROM ecommerce.orders
        GROUP BY customer_id
    ) AS t
);
-- 4. Find all products whose price is higher than the average product price.
SELECT *
FROM ecommerce.products
WHERE price > (
    SELECT AVG(price)
    FROM ecommerce.products
);
-- 5. Find products whose price is greater than the average price of their own category.
SELECT product_name,
       category,
       price
FROM ecommerce.products p
WHERE price > (
    SELECT AVG(price)
    FROM ecommerce.products p2
    WHERE p2.category = p.category
);
-- 6. Find the customer(s) who placed the most recent order.
SELECT DISTINCT customer_id
FROM ecommerce.orders
WHERE order_date = (
    SELECT MAX(order_date)
    FROM ecommerce.orders
);
-- 7. Find all customers who have placed more orders than the average number of orders per customer.
SELECT customer_id,
       COUNT(order_id) AS total_orders
FROM ecommerce.orders
GROUP BY customer_id
HAVING COUNT(order_id) > (
    SELECT AVG(order_count)
    FROM (
        SELECT COUNT(order_id) AS order_count
        FROM ecommerce.orders
        GROUP BY customer_id
    ) AS t
);
-- 8. Find the product(s) with the highest price in each category.
SELECT product_name,
       category,
       price
FROM ecommerce.products p
WHERE price = (
    SELECT MAX(price)
    FROM ecommerce.products p2
    WHERE p2.category = p.category
);
-- 9. Find all orders placed by the customer who has spent the most money overall.
SELECT *
FROM ecommerce.orders
WHERE customer_id = (
    SELECT customer_id
    FROM (
        SELECT customer_id,
               SUM(total_amount) AS total_spending
        FROM ecommerce.orders
        GROUP BY customer_id
        ORDER BY total_spending DESC
        LIMIT 1
    ) AS t
);


-- 10. Find customers who have placed an order with an amount greater than ₹1,000.
SELECT customer_id,
       first_name,
       last_name
FROM ecommerce.customers
WHERE customer_id IN (
    SELECT customer_id
    FROM ecommerce.orders
    WHERE total_amount > 1000
);


