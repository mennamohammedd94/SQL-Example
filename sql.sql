CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    category VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT
);
INSERT INTO customers (name, email, city)
VALUES 
('Ahmed Ali', 'ahmed@gmail.com', 'Cairo'),
('Mona Hassan', 'mona@gmail.com', 'Minya'),
('Omar Samir', 'omar@gmail.com', 'Giza');

INSERT INTO products (product_name, price, category)
VALUES 
('Laptop', 15000, 'Electronics'),
('Phone', 8000, 'Electronics'),
('Book SQL', 300, 'Books');

INSERT INTO orders (customer_id, order_date)
VALUES 
(1, '2026-04-01'),
(2, '2026-04-02'),
(1, '2026-04-03');

INSERT INTO order_items (order_id, product_id, quantity)
VALUES 
(1, 1, 1),
(1, 3, 2),
(2, 2, 1),
(3, 3, 5);

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;


-- 1. Calculate total sales for each customer
SELECT 
    c.customer_id,
    c.name,
    SUM(oi.quantity * p.price) AS total_sales
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name;


-- 2. Find the top customer (highest total purchases)
SELECT 
    c.customer_id,
    c.name,
    SUM(oi.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 1;


-- 3. Find the most sold product
SELECT 
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sold DESC
LIMIT 1;


-- 4. Calculate total revenue for each category
SELECT 
    p.category,
    SUM(oi.quantity * p.price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category;


-- 5. Show every purchase (customer name + product + quantity + price)
SELECT 
    c.name AS customer_name,
    p.product_name,
    oi.quantity,
    p.price,
    (oi.quantity * p.price) AS total_price
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;