CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);



INSERT INTO customers (customer_name, city) VALUES
('Alice', 'Chennai'),
('Bob', 'Mumbai'),
('Charlie', 'Delhi'),
('David', 'Bangalore'),
('Eve', 'Hyderabad');


INSERT INTO orders (customer_id, order_date, amount) VALUES
(1, '2026-04-01', 1000.00),
(2, '2026-04-02', 1500.50),
(1, '2026-04-03', 2000.75),
(3, '2026-04-04', 500.00),
(4, '2026-04-05', 750.25);

SELECT 
    c.customer_name,
    o.order_id,
    o.order_date,
    o.amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

SELECT 
    c.customer_name,
    o.order_id,
    o.order_date,
    o.amount
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;
