CREATE DATABASE retail_analytics_db;
USE retail_analytics_db;
SHOW DATABASES;

CREATE TABLE regions (
 region_id INT AUTO_INCREMENT PRIMARY KEY,
 region_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE categories (
 category_id INT AUTO_INCREMENT PRIMARY KEY,
 category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE customers (
 customer_id INT AUTO_INCREMENT PRIMARY KEY,
 customer_name VARCHAR(100) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE,
 city VARCHAR(100) NOT NULL,
 region_id INT NOT NULL,
 signup_date DATE NOT NULL,
 customer_segment VARCHAR(30) DEFAULT 'Regular',

 FOREIGN KEY (region_id) REFERENCES regions(region_id),
 
 CHECK (customer_segment IN ('Regular', 'Premium', 'VIP'))
);

CREATE TABLE products (
 product_id INT AUTO_INCREMENT PRIMARY KEY,
 product_name VARCHAR(150) NOT NULL,
 category_id INT NOT NULL,
 cost DECIMAL(10,2) NOT NULL,
 selling_price DECIMAL(10,2) NOT NULL,
 stock_quantity INT NOT NULL DEFAULT 0,

 FOREIGN KEY (category_id) REFERENCES categories(category_id),

 CHECK (cost >= 0),
 CHECK (selling_price > 0),
 CHECK (stock_quantity >= 0)
);

CREATE TABLE employees (
 employee_id INT AUTO_INCREMENT PRIMARY KEY,
 employee_name VARCHAR(100) NOT NULL,
 job_title VARCHAR(100) NOT NULL,
 region_id INT NOT NULL,
 salary DECIMAL(10,2) NOT NULL,

 FOREIGN KEY (region_id) REFERENCES regions(region_id),

 CHECK (salary >= 0)
);

CREATE TABLE orders (
 order_id INT AUTO_INCREMENT PRIMARY KEY,
 customer_id INT NOT NULL,
 employee_id INT NOT NULL,
 order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 status VARCHAR(30) NOT NULL DEFAULT 'Pending',
 sales_channel VARCHAR(30) NOT NULL,

 FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
 FOREIGN KEY (employee_id) REFERENCES employees(employee_id),

 CHECK (status IN ('Pending', 'Processing', 'Delivered', 'Cancelled', 'Returned')),
 CHECK (sales_channel IN ('Online', 'Store', 'Mobile App'))
);

CREATE TABLE order_items (
 order_item_id INT AUTO_INCREMENT PRIMARY KEY,
 order_id INT NOT NULL,
 product_id INT NOT NULL,
 quantity INT NOT NULL,
 price DECIMAL(10,2) NOT NULL,
 discount DECIMAL(5,2) NOT NULL DEFAULT 0,

 FOREIGN KEY (order_id) REFERENCES orders(order_id),
 FOREIGN KEY (product_id) REFERENCES products(product_id),

 CHECK (quantity > 0),
 CHECK (price > 0),
 CHECK (discount >= 0 AND discount <= 100)
);

CREATE TABLE payments (
 payment_id INT AUTO_INCREMENT PRIMARY KEY,
 order_id INT NOT NULL,
 payment_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 payment_method VARCHAR(30) NOT NULL,
 payment_status VARCHAR(30) NOT NULL DEFAULT 'Pending',
 amount DECIMAL(12,2) NOT NULL,

 FOREIGN KEY (order_id) REFERENCES orders(order_id),

 CHECK (payment_method IN ('Cash', 'Card', 'UPI', 'Net Banking')),
 CHECK (payment_status IN ('Pending', 'Completed', 'Failed', 'Refunded')),
 CHECK (amount > 0)
);

CREATE TABLE returns (
 return_id INT AUTO_INCREMENT PRIMARY KEY,
 order_item_id INT NOT NULL,
 return_date DATE NOT NULL,
 quantity INT NOT NULL,
 reason VARCHAR(300) NOT NULL,
 refund_amount DECIMAL(12,2) NOT NULL,

 FOREIGN KEY (order_item_id) REFERENCES order_items(order_item_id),

 CHECK (quantity > 0),
 CHECK (refund_amount >= 0)
);

SHOW TABLES;

DESCRIBE categories;

# TASK 2

INSERT INTO regions (region_name)
VALUES
('North'),
('South'),
('East'),
('West'),
('Central');

SELECT * FROM regions;

INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Clothing'),
('Furniture'),
('Home Appliances'),
('Sports'),
('Beauty and Personal Care'),
('Books and Stationery'),
('Grocery');

SELECT * FROM categories;

INSERT INTO customers
(customer_name, email, city, region_id, signup_date, customer_segment)
VALUES
('Aarav Sharma', 'aarav@gmail.com', 'Delhi', 1, '2025-01-15', 'Premium'),
('Priya Nair', 'priya@gmail.com', 'Kochi', 2, '2025-02-10', 'Regular'),
('Rahul Verma', 'rahul@gmail.com', 'Kolkata', 3, '2025-03-05', 'VIP'),
('Sneha Reddy', 'sneha@gmail.com', 'Mumbai', 4, '2025-03-20', 'Premium'),
('Arjun Menon', 'arjun@gmail.com', 'Chennai', 2, '2025-04-12', 'Regular'),
('Ananya Das', 'ananya@gmail.com', 'Bhubaneswar', 3, '2025-05-18', 'Regular'),
('Vikram Patel', 'vikram@gmail.com', 'Ahmedabad', 5, '2025-06-22', 'VIP'),
('Meera Thomas', 'meera@gmail.com', 'Thiruvananthapuram', 2, '2025-07-08', 'Premium'),
('Karan Singh', 'karan@gmail.com', 'Jaipur', 1, '2025-08-14', 'Regular'),
('Divya Iyer', 'divya@gmail.com', 'Bengaluru', 4, '2025-09-03', 'VIP'),
('Rohan Gupta', 'rohan@gmail.com', 'Lucknow', 1, '2025-10-11', 'Regular'),
('Ishita Roy', 'ishita@gmail.com', 'Patna', 5, '2025-11-25', 'Premium'),
('Aditya Kumar', 'aditya@gmail.com', 'Hyderabad', 2, '2025-12-01', 'Regular'),
('Kavya Shah', 'kavya@gmail.com', 'Surat', 4, '2025-12-05', 'VIP'),
('Nikhil Bose', 'nikhil@gmail.com', 'Guwahati', 3, '2025-12-10', 'Premium'),
('Pooja Mishra', 'pooja@gmail.com', 'Bhopal', 5, '2025-12-15', 'Regular'),
('Sanjay Rao', 'sanjay@gmail.com', 'Pune', 4, '2025-12-20', 'Premium'),
('Aisha Khan', 'aisha@gmail.com', 'Chandigarh', 1, '2025-12-22', 'VIP'),
('Varun Pillai', 'varun@gmail.com', 'Thrissur', 2, '2025-12-25', 'Regular'),
('Neha Joshi', 'neha@gmail.com', 'Nagpur', 5, '2025-12-28', 'Premium');

SELECT * FROM customers;

INSERT INTO products
(product_name, category_id, cost, selling_price, stock_quantity)
VALUES
('Laptop', 1, 45000, 55000, 25),
('Smartphone', 1, 15000, 20000, 40),
('Headphones', 1, 800, 1500, 60),
('Smart Watch', 1, 2500, 4000, 30),
('Men T-Shirt', 2, 300, 600, 100),
('Women Jeans', 2, 700, 1200, 50),
('Formal Shirt', 2, 500, 900, 70),
('Office Chair', 3, 2500, 4000, 20),
('Dining Table', 3, 8000, 12000, 10),
('Bookshelf', 3, 3000, 5000, 15),
('Refrigerator', 4, 18000, 25000, 12),
('Washing Machine', 4, 14000, 19000, 18),
('Mixer Grinder', 4, 1800, 2800, 35),
('Cricket Bat', 5, 1200, 2000, 25),
('Football', 5, 400, 800, 45),
('Face Wash', 6, 120, 250, 80),
('Skin Cream', 6, 200, 350, 65),
('Notebook', 7, 40, 80, 150),
('Pen Set', 7, 60, 120, 100),
('Rice Bag 5kg', 8, 250, 350, 90);

SELECT * FROM products;

INSERT INTO employees
(employee_name, job_title, region_id, salary)
VALUES
('Amit Sharma', 'Sales Manager', 1, 45000),
('Neeraj Kumar', 'Sales Executive', 1, 28000),
('Lakshmi Nair', 'Sales Manager', 2, 48000),
('Anil Menon', 'Sales Executive', 2, 30000),
('Rakesh Das', 'Sales Executive', 3, 27000),
('Suresh Patel', 'Regional Manager', 4, 55000),
('Kiran Shah', 'Sales Executive', 4, 29000),
('Manoj Gupta', 'Sales Manager', 5, 46000),
('Deepa Roy', 'Sales Executive', 3, 31000),
('Rahul Pillai', 'Inventory Manager', 2, 38000);

SELECT * FROM employees;

INSERT INTO orders
(customer_id, employee_id, order_date, status, sales_channel)
VALUES
(1, 1, '2025-01-05 10:30:00', 'Delivered', 'Online'),
(2, 3, '2025-01-08 12:15:00', 'Delivered', 'Store'),
(3, 5, '2025-01-12 14:20:00', 'Processing', 'Mobile App'),
(4, 6, '2025-01-15 11:00:00', 'Delivered', 'Online'),
(5, 4, '2025-02-02 09:45:00', 'Delivered', 'Store'),
(6, 9, '2025-02-05 16:30:00', 'Pending', 'Online'),
(7, 8, '2025-02-10 13:10:00', 'Delivered', 'Mobile App'),
(8, 3, '2025-02-14 15:00:00', 'Cancelled', 'Online'),
(9, 2, '2025-02-18 10:20:00', 'Delivered', 'Store'),
(10, 7, '2025-03-01 12:00:00', 'Delivered', 'Online'),
(11, 1, '2025-03-04 14:45:00', 'Processing', 'Mobile App'),
(12, 8, '2025-03-08 11:30:00', 'Delivered', 'Store'),
(13, 4, '2025-03-12 17:00:00', 'Delivered', 'Online'),
(14, 6, '2025-03-15 09:15:00', 'Pending', 'Mobile App'),
(15, 5, '2025-03-20 13:40:00', 'Delivered', 'Store'),
(16, 9, '2025-04-02 10:00:00', 'Delivered', 'Online'),
(17, 7, '2025-04-06 15:20:00', 'Returned', 'Mobile App'),
(18, 2, '2025-04-10 12:30:00', 'Delivered', 'Store'),
(19, 3, '2025-04-15 16:10:00', 'Processing', 'Online'),
(20, 10, '2025-04-20 11:45:00', 'Delivered', 'Mobile App'),
(1, 1, '2025-05-02 09:30:00', 'Delivered', 'Online'),
(2, 4, '2025-05-05 14:00:00', 'Delivered', 'Store'),
(3, 5, '2025-05-10 10:45:00', 'Cancelled', 'Mobile App'),
(4, 6, '2025-05-15 13:20:00', 'Delivered', 'Online'),
(5, 3, '2025-05-20 16:30:00', 'Processing', 'Store'),
(6, 9, '2025-06-01 11:15:00', 'Delivered', 'Online'),
(7, 8, '2025-06-05 12:40:00', 'Delivered', 'Mobile App'),
(8, 4, '2025-06-10 15:30:00', 'Pending', 'Store'),
(9, 2, '2025-06-15 10:10:00', 'Delivered', 'Online'),
(10, 7, '2025-06-20 14:50:00', 'Delivered', 'Mobile App');

SELECT * FROM orders;

INSERT INTO order_items
(order_id, product_id, quantity, price, discount)
VALUES
(1, 1, 1, 55000, 5),
(1, 3, 2, 1500, 0),
(2, 5, 3, 600, 10),
(2, 18, 5, 80, 0),
(3, 2, 1, 20000, 5),
(3, 4, 1, 4000, 0),
(4, 11, 1, 25000, 10),
(4, 16, 2, 250, 0),
(5, 6, 2, 1200, 5),
(5, 7, 1, 900, 0),
(6, 14, 1, 2000, 0),
(6, 15, 2, 800, 0),
(7, 12, 1, 19000, 5),
(7, 13, 2, 2800, 0),
(8, 8, 1, 4000, 0),
(8, 19, 3, 120, 0),
(9, 9, 1, 12000, 10),
(9, 10, 1, 5000, 0),
(10, 1, 1, 55000, 5),
(10, 17, 2, 350, 0),
(11, 3, 1, 1500, 0),
(11, 5, 2, 600, 5),
(12, 20, 3, 350, 0),
(12, 18, 5, 80, 0),
(13, 2, 2, 20000, 5),
(13, 4, 1, 4000, 0),
(14, 11, 1, 25000, 0),
(14, 13, 1, 2800, 0),
(15, 6, 1, 1200, 0),
(15, 15, 3, 800, 5),
(16, 7, 2, 900, 0),
(16, 16, 2, 250, 0),
(17, 12, 1, 19000, 10),
(17, 14, 1, 2000, 0),
(18, 8, 2, 4000, 5),
(18, 10, 1, 5000, 0),
(19, 1, 1, 55000, 0),
(19, 3, 2, 1500, 0),
(20, 9, 1, 12000, 5),
(20, 19, 2, 120, 0),
(21, 2, 1, 20000, 0),
(21, 5, 2, 600, 0),
(22, 11, 1, 25000, 5),
(22, 17, 2, 350, 0),
(23, 15, 2, 800, 0);

SELECT * FROM order_items;

INSERT INTO payments
(order_id, payment_date, payment_method, payment_status, amount)
VALUES
(1, '2025-01-05 10:35:00', 'UPI', 'Completed', 55225),
(2, '2025-01-08 12:20:00', 'Card', 'Completed', 2020),
(3, '2025-01-12 14:25:00', 'Net Banking', 'Pending', 24000),
(4, '2025-01-15 11:05:00', 'UPI', 'Completed', 23250),
(5, '2025-02-02 09:50:00', 'Cash', 'Completed', 3180),
(6, '2025-02-05 16:35:00', 'Card', 'Pending', 3600),
(7, '2025-02-10 13:15:00', 'UPI', 'Completed', 24320),
(8, '2025-02-14 15:05:00', 'Card', 'Failed', 9000),
(9, '2025-02-18 10:25:00', 'Cash', 'Completed', 15800),
(10, '2025-03-01 12:05:00', 'UPI', 'Completed', 55565),
(11, '2025-03-04 14:50:00', 'Card', 'Pending', 2640),
(12, '2025-03-08 11:35:00', 'Cash', 'Completed', 1450),
(13, '2025-03-12 17:05:00', 'Net Banking', 'Completed', 41800),
(14, '2025-03-15 09:20:00', 'UPI', 'Pending', 27800),
(15, '2025-03-20 13:45:00', 'Card', 'Completed', 3420),
(16, '2025-04-02 10:05:00', 'Cash', 'Completed', 2300),
(17, '2025-04-06 15:25:00', 'UPI', 'Refunded', 19000),
(18, '2025-04-10 12:35:00', 'Card', 'Completed', 12300),
(19, '2025-04-15 16:15:00', 'Net Banking', 'Pending', 58000),
(20, '2025-04-20 11:50:00', 'UPI', 'Completed', 12540),
(21, '2025-05-02 09:35:00', 'Card', 'Completed', 21200),
(22, '2025-05-05 14:05:00', 'UPI', 'Completed', 25365),
(23, '2025-05-10 10:50:00', 'Cash', 'Failed', 1600),
(24, '2025-05-15 13:25:00', 'Card', 'Completed', 41800),
(25, '2025-05-20 16:35:00', 'UPI', 'Pending', 2040),
(26, '2025-06-01 11:20:00', 'Net Banking', 'Completed', 3600),
(27, '2025-06-05 12:45:00', 'UPI', 'Completed', 24320),
(28, '2025-06-10 15:35:00', 'Cash', 'Pending', 8500),
(29, '2025-06-15 10:15:00', 'Card', 'Completed', 20000),
(30, '2025-06-20 14:55:00', 'UPI', 'Completed', 12420);

SELECT * FROM payments;

INSERT INTO returns
(order_item_id, return_date, quantity, reason, refund_amount)
VALUES
(13, '2025-02-15', 1, 'Damaged product', 19000),
(15, '2025-02-20', 1, 'Wrong product delivered', 4000),
(22, '2025-03-10', 1, 'Product not working', 1500),
(27, '2025-03-18', 1, 'Defective product', 25000),
(30, '2025-03-25', 1, 'Quality issue', 760),
(33, '2025-04-12', 1, 'Damaged packaging', 19000),
(35, '2025-04-15', 1, 'Wrong size', 4000),
(37, '2025-04-20', 1, 'Product malfunction', 55000),
(40, '2025-05-05', 1, 'Customer changed mind', 11400),
(43, '2025-06-10', 1, 'Damaged product', 23750);

SELECT * FROM returns;

SELECT 'regions' AS table_name, COUNT(*) AS total_records FROM regions
UNION ALL
SELECT 'categories', COUNT(*) FROM categories
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'returns', COUNT(*) FROM returns;

UPDATE products
SET selling_price = 1800
WHERE product_id = 3;

SELECT * FROM products;

UPDATE customers
SET city = 'Thrissur'
WHERE customer_id = 2;

SELECT * FROM customers WHERE customer_id = 2;

INSERT INTO customers
(customer_name, email, city, region_id, signup_date, customer_segment)
VALUES
('Test Customer', 'testcustomer@gmail.com', 'Kochi', 2, '2025-12-30', 'Regular');

SELECT * FROM customers WHERE email = 'testcustomer@gmail.com';

DELETE FROM customers WHERE email = 'testcustomer@gmail.com';

#TASK 3

SELECT * FROM customers WHERE city = 'Mumbai';
SELECT * FROM products WHERE selling_price > 1000;
SELECT * FROM orders WHERE order_date BETWEEN '2025-01-01' AND '2025-03-31';
SELECT * FROM products WHERE stock_quantity < 25;
SELECT * FROM products ORDER BY selling_price DESC LIMIT 5;
SELECT * FROM customers WHERE customer_name LIKE 'A%';
SELECT * FROM orders WHERE status IN ('Pending','Processing');
SELECT * FROM products ORDER BY selling_price DESC;
SELECT * FROM customers LIMIT 5;
SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_orders FROM orders;

#TASK 4

# total sales value for each month.
SELECT 
  MONTHNAME(o.order_date) AS sales_month,
  SUM(oi.quantity * oi.price * (1 - oi.discount / 100)) AS total_sales
FROM orders o
JOIN order_items oi
  on o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY MONTH(o.order_date), MONTHNAME(o.order_date)
ORDER BY MONTH(o.order_date);

# top five products based on sales value.
SELECT 
  p.product_name,
  SUM(oi.quantity * oi.price * (1 - oi.discount / 100)) AS total_sales
FROM products p
JOIN order_items oi
  ON p.product_id = oi.product_id
JOIN orders o
  ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_sales DESC
LIMIT 5;

SELECT 
  AVG(order_total) AS average_order_value
FROM (
  SELECT
    o.order_id,
    SUM(oi.quantity * oi.price * (1-oi.discount/100)) AS order_total
  FROM orders o
  JOIN order_items oi
    ON o.order_id = oi.order_id
  WHERE o.status = 'Delivered'
  GROUP BY o.order_id ) AS order_values;

# average order value.
SELECT 
  c.category_name,
  SUM(oi.quantity) AS total_units_sold
FROM categories c
JOIN products p
  ON c.category_id = p.product_id
JOIN order_items oi
  ON p.product_id = oi.product_id
JOIN orders o
  ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY c.category_id, c.category_name
ORDER BY total_units_sold DESC;

# total units sold for each product category.
SELECT
  r.region_name,
  o.sales_channel,
  SUM(oi.quantity * oi.price * (1-oi.discount/100)) as total_sales
FROM regions r
JOIN employees e
  ON r.region_id = e.region_id
JOIN orders o
  ON e.employee_id = o.employee_id
JOIN order_items oi
  ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY r.region_id,r.region_name,o.sales_channel
ORDER BY total_sales DESC;

# total sales by region and sales channel.
SELECT 
  c.customer_id,
  c.customer_name,
  COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
  ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC;

# highest value order 
SELECT
  o.order_id,
  SUM(oi.quantity * oi.price * (1-oi.discount/100)) AS order_total
FROM orders o
JOIN order_items oi
  ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY o.order_id
ORDER BY order_total DESC LIMIT 1;

# total sales handled by each employee
SELECT
  e.employee_id,
  e.employee_name,
  SUM(oi.quantity * oi.price * (1-oi.discount/100)) AS total_sales
FROM employees e
JOIN orders o
  ON e.employee_id = o.employee_id
JOIN order_items oi
  ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY e.employee_id, e.employee_name
ORDER BY total_sales DESC;

# number of orders across different statuses.
SELECT
  status,
  COUNT(order_id) AS total_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;

# most frequently purchased product.
SELECT 
  p.product_id,
  p.product_name,
  SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi
  ON p.product_id = oi.product_id
JOIN orders o
  ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC LIMIT 1;

#TASK 5

# order with customer name, order date and order status.
SELECT
  c.customer_id,
  c.customer_name,
  o.order_date,
  o.status
FROM customers c
INNER JOIN orders o
  ON c.customer_id = o.order_id;
  
# product names with their category names
SELECT 
  p.product_name,
  c.category_name
FROM products p
INNER JOIN categories c
  ON p.category_id = c.category_id;
  
# customers who have never placed an order
SELECT 
  c.customer_id,
  c.customer_name
FROM customers c
LEFT JOIN orders o
  ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

# products that have never been sold
SELECT
  p.product_id,
  p.product_name
FROM products p
LEFT JOIN order_items oi
  ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

# products priced above the average product price
SELECT
  product_id, product_name, selling_price
FROM products
WHERE selling_price > ( SELECT AVG(selling_price) FROM products);

# sales value by customer
SELECT
  c.customer_id,
  c.customer_name,
  SUM(oi.quantity * oi.price * (1-oi.discount/100)) AS total_sales
FROM customers c
INNER JOIN orders o
  ON c.customer_id = o.customer_id
INNER JOIN order_items oi
  ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_sales DESC;

# customers whose total purchases exceed the average customer purchase value
SELECT
  c.customer_id,
  c.customer_name,
  SUM(oi.quantity * oi.price * (1 - oi.discount / 100)) AS total_purchases
FROM customers c
INNER JOIN orders o
  ON c.customer_id = o.customer_id
INNER JOIN order_items oi
  ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
HAVING SUM(oi.quantity * oi.price * (1 - oi.discount / 100)) > (
   SELECT AVG(customer_total)
   FROM (SELECT o.customer_id, SUM(oi.quantity * oi.price * (1 - oi.discount / 100)) AS customer_total
         FROM orders o
         INNER JOIN order_items oi
		  ON o.order_id = oi.order_id
         WHERE o.status = 'Delivered'
         GROUP BY o.customer_id ) AS customer_sales
)
ORDER BY total_purchases DESC;

# payment details alongside order and customer information
SELECT
  p.payment_id,
  o.order_id,
  c.customer_name,
  p.payment_date,
  p.payment_method,
  p.payment_status,
  p.amount
FROM payments p
INNER JOIN orders o
  ON p.order_id = o.order_id
INNER JOIN customers c
  ON o.customer_id = c.customer_id;
  
# employees who have not handled any orders
SELECT
  e.employee_id,
  e.employee_name
FROM employees e
LEFT JOIN orders o
  ON e.employee_id = o.employee_id
WHERE o.order_id IS NULL;

# returned products and their refund amounts
SELECT
  p.product_name,
  r.return_date,
  r.quantity,
  r.reason,
  r.refund_amount
FROM returns r
INNER JOIN order_items oi
  ON r.order_item_id = oi.order_item_id
INNER JOIN products p
  ON oi.product_id = p.product_id;
  
#TASK 6

# Categorise orders into Low, Medium and High value using CASE
SELECT
  o.order_id,
  SUM(oi.quantity * oi.price * (1-oi.discount/100)) AS total_sales,
  
CASE 
  WHEN SUM(oi.quantity * oi.price * (1-oi.discount/100)) < 2000
   THEN 'Low'
  WHEN SUM(oi.quantity * oi.price * (1-oi.discount/100)) BETWEEN 2000 AND 8000
   THEN 'Medium'
  ELSE 'High'
END AS order_category

FROM orders o
INNER JOIN order_items oi
  ON o.order_id = oi.order_id
GROUP BY o.order_id;

# Rank products by sales value using RANK() or DENSE_RANK()
WITH product_sales AS (
  SELECT 
    p.product_id,
    p.product_name,
    SUM(oi.quantity * oi.price * (1-oi.discount/100)) AS total_sales
  FROM products p
  INNER JOIN order_items oi
    ON p.product_id = oi.product_id
  INNER JOIN orders o
    ON oi.order_id = o.order_id
  WHERE o.status = 'Delivered'
  GROUP BY p.product_id, p.product_name )
  
SELECT 
  product_id,
  product_name,
  total_sales,
  RANK() OVER (ORDER BY total_sales DESC) AS sales_rank
FROM product_sales
ORDER BY sales_rank;

# each customer's first order and most recent order
SELECT
  c.customer_id,
  c.customer_name,
  MIN(o.order_date) AS first_order_date,
  MAX(o.order_date) AS most_recent_order_date
FROM customers c
INNER JOIN orders o
  ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY c.customer_id;

# cumulative monthly sales
WITH monthly_sales AS (
  SELECT
   DATE_FORMAT(o.order_date, '%Y-%m-01') AS sales_month, SUM(oi.quantity * oi.price * (1 - oi.discount / 100)) AS total_sales
  FROM orders o
  INNER JOIN order_items oi
   ON o.order_id = oi.order_id
  WHERE o.status = 'Delivered'
  GROUP BY DATE_FORMAT(o.order_date, '%Y-%m-01')
)
SELECT
  sales_month,
  total_sales,
  SUM(total_sales) OVER ( ORDER BY sales_month ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW ) AS cumulative_sales
FROM monthly_sales
ORDER BY sales_month;

# Compare monthly sales with the previous month using LAG()
WITH monthly_sales AS (
  SELECT
    DATE_FORMAT(o.order_date, '%Y-%m-01') AS sales_month,
    SUM(oi.quantity * oi.price * (1 - oi.discount / 100)) AS total_sales
  FROM orders o
  INNER JOIN order_items oi
    ON o.order_id = oi.order_id
  WHERE o.status = 'Delivered'
  GROUP BY DATE_FORMAT(o.order_date, '%Y-%m-01')
)
SELECT
  sales_month,
  total_sales,
  LAG(total_sales) OVER ( ORDER BY sales_month ) AS previous_month_sales
FROM monthly_sales
ORDER BY sales_month;

# percentage change in monthly sales
WITH monthly_sales AS (
  SELECT
    DATE_FORMAT(o.order_date, '%Y-%m-01') AS sales_month,
    SUM(oi.quantity * oi.price * (1 - oi.discount / 100)) AS total_sales
  FROM orders o
  INNER JOIN order_items oi
    ON o.order_id = oi.order_id
  WHERE o.status = 'Delivered'
  GROUP BY DATE_FORMAT(o.order_date, '%Y-%m-01')
),
sales_comparison AS (
  SELECT
    sales_month,
    total_sales,
  LAG(total_sales) OVER ( ORDER BY sales_month ) AS previous_month_sales
  FROM monthly_sales
)
SELECT
  sales_month,
  total_sales,
  previous_month_sales,
ROUND(
  ((total_sales - previous_month_sales) / NULLIF(previous_month_sales, 0)) * 100, 2 ) AS percentage_change
FROM sales_comparison
ORDER BY sales_month;

# top-selling product within each category
WITH product_sales AS (
  SELECT
	c.category_id,
	c.category_name,
	p.product_id,
	p.product_name,
	SUM(oi.quantity * oi.price * (1 - oi.discount / 100)) AS total_sales
  FROM categories c
  INNER JOIN products p
	ON c.category_id = p.category_id
  INNER JOIN order_items oi
	ON p.product_id = oi.product_id
  INNER JOIN orders o
	ON oi.order_id = o.order_id
  WHERE o.status = 'Delivered'
  GROUP BY
	c.category_id,
	c.category_name,
	p.product_id,
	p.product_name
),
ranked_products AS (
  SELECT
	category_name,
	product_name,
	total_sales,
  RANK() OVER (
	PARTITION BY category_id
	ORDER BY total_sales DESC ) AS product_rank
  FROM product_sales
)
SELECT
    category_name,
    product_name,
    total_sales
FROM ranked_products
WHERE product_rank = 1
ORDER BY category_name;

# customers whose spending is above the overall average
WITH customer_spending AS (
  SELECT
	c.customer_id,
	c.customer_name,
	COALESCE( SUM(oi.quantity * oi.price * (1 - oi.discount / 100)), 0 ) AS total_spending
  FROM customers c
  LEFT JOIN orders o
	ON c.customer_id = o.customer_id
	AND o.status = 'Delivered'
  LEFT JOIN order_items oi
	ON o.order_id = oi.order_id
  GROUP BY c.customer_id, c.customer_name
)
SELECT
  customer_id,
  customer_name,
  total_spending
FROM customer_spending
WHERE total_spending > (
  SELECT AVG(total_spending)
  FROM customer_spending
)
ORDER BY total_spending DESC;

# each product's contribution to total sales
WITH product_sales AS (
  SELECT
	p.product_id,
	p.product_name,
	SUM(oi.quantity * oi.price * (1 - oi.discount / 100)) AS total_sales
  FROM products p
  INNER JOIN order_items oi
	ON p.product_id = oi.product_id
  INNER JOIN orders o
	ON oi.order_id = o.order_id
  WHERE o.status = 'Delivered'
  GROUP BY p.product_id, p.product_name
)
SELECT   
  product_id,
  product_name,
  total_sales,
  ROUND( (total_sales / SUM(total_sales) OVER ()) * 100, 2 ) AS sales_contribution_percentage    
FROM product_sales
ORDER BY sales_contribution_percentage DESC;

# Segment customers based on purchase frequency and total spending
WITH customer_data AS (
  SELECT
	c.customer_id,
	c.customer_name,
	COUNT(DISTINCT o.order_id) AS total_orders,
	COALESCE( SUM(oi.quantity * oi.price * (1 - oi.discount / 100)), 0 ) AS total_spending
  FROM customers c
  LEFT JOIN orders o
	ON c.customer_id = o.customer_id
	AND o.status = 'Delivered'
  LEFT JOIN order_items oi
	ON o.order_id = oi.order_id
  GROUP BY c.customer_id, c.customer_name
)
SELECT
  customer_id,
  customer_name,
  total_orders,
  total_spending,
CASE
  WHEN total_orders >= 3 AND total_spending >= 5000
  THEN 'Frequent - High Spending'

  WHEN total_orders >= 3 AND total_spending < 5000
  THEN 'Frequent - Low Spending'

  WHEN total_orders < 3 AND total_spending >= 5000
  THEN 'Occasional - High Spending'

  ELSE 'Occasional - Low Spending'
END AS customer_segment

FROM customer_data
ORDER BY total_spending DESC;

#TASK 7

# Check for missing or invalid data
SELECT *
FROM customers
WHERE customer_name IS NULL
   OR TRIM(customer_name) = ''
   OR email IS NULL
   OR TRIM(email) = ''
   OR city IS NULL
   OR TRIM(city) = ''
   OR region_id IS NULL
   OR signup_date IS NULL;
   
   SELECT *
FROM orders
WHERE customer_id IS NULL
   OR employee_id IS NULL
   OR order_date IS NULL
   OR status IS NULL
   OR sales_channel IS NULL;
   
SELECT *
FROM payments
WHERE order_id IS NULL
   OR payment_date IS NULL
   OR payment_method IS NULL
   OR payment_status IS NULL
   OR amount IS NULL;
   
# Identify duplicate customer emails
SELECT
    LOWER(TRIM(email)) AS normalized_email,
    COUNT(*) AS duplicate_count
FROM customers
WHERE email IS NOT NULL
  AND TRIM(email) <> ''
GROUP BY LOWER(TRIM(email))
HAVING COUNT(*) > 1;

# Find products with a selling price below their cost
SELECT
    product_id,
    product_name,
    cost,
    selling_price
FROM products
WHERE selling_price < cost;

# Verify that order quantities and payment amounts are valid
SELECT *
FROM order_items
WHERE quantity IS NULL
   OR quantity <= 0
   OR price IS NULL
   OR price <= 0
   OR discount IS NULL
   OR discount < 0
   OR discount > 100;
   
  SELECT *
FROM payments
WHERE amount IS NULL
   OR amount <= 0;
   
# Check whether foreign-key relationships are consistent
SELECT c.*
FROM customers c
LEFT JOIN regions r
    ON c.region_id = r.region_id
WHERE r.region_id IS NULL;

SELECT p.*
FROM products p
LEFT JOIN categories c
    ON p.category_id = c.category_id
WHERE c.category_id IS NULL;

SELECT e.*
FROM employees e
LEFT JOIN regions r
    ON e.region_id = r.region_id
WHERE r.region_id IS NULL;

SELECT o.*
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT o.*
FROM orders o
LEFT JOIN employees e
    ON o.employee_id = e.employee_id
WHERE e.employee_id IS NULL;

SELECT oi.*
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_id IS NULL
   OR p.product_id IS NULL;
   
SELECT p.*
FROM payments p
LEFT JOIN orders o
    ON p.order_id = o.order_id
WHERE o.order_id IS NULL;

SELECT r.*
FROM returns r
LEFT JOIN order_items oi
    ON r.order_item_id = oi.order_item_id
WHERE oi.order_item_id IS NULL;

# Investigate orders with missing payment records
SELECT
    o.order_id,
    o.order_date,
    o.status,
    o.customer_id
FROM orders o
LEFT JOIN payments p
    ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;

# Compare order totals with payment records and document discrepancies
WITH order_totals AS (
    SELECT
        o.order_id,
        SUM(oi.quantity * oi.price *
            (1 - oi.discount / 100)) AS order_total
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY o.order_id
),

payment_totals AS (
    SELECT
        order_id,
        SUM(amount) AS total_paid
    FROM payments
    WHERE payment_status = 'Completed'
    GROUP BY order_id
)

SELECT
    ot.order_id,
    ROUND(ot.order_total, 2) AS order_total,
    ROUND(COALESCE(pt.total_paid, 0), 2) AS total_paid,
    ROUND(ot.order_total -
          COALESCE(pt.total_paid, 0), 2) AS difference
FROM order_totals ot
LEFT JOIN payment_totals pt
    ON ot.order_id = pt.order_id
WHERE ABS(ot.order_total -
          COALESCE(pt.total_paid, 0)) > 0.01;
          
# Check whether returned quantities exceed the quantities originally purchased
SELECT
    oi.order_item_id,
    p.product_name,
    oi.quantity AS purchased_quantity,
    SUM(r.quantity) AS returned_quantity
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN returns r
    ON oi.order_item_id = r.order_item_id
GROUP BY
    oi.order_item_id,
    p.product_name,
    oi.quantity
HAVING SUM(r.quantity) > oi.quantity;

#TASK 8

# Create a reusable sales summary view
CREATE VIEW sales_summary_view AS
SELECT
    o.order_id,
    o.order_date,
    c.customer_name,
    o.sales_channel,
    o.status,
    SUM(
        oi.quantity * oi.price *
        (1 - oi.discount / 100)
    ) AS total_sales
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY
    o.order_id,
    o.order_date,
    c.customer_name,
    o.sales_channel,
    o.status;
SELECT *
FROM sales_summary_view;

# Create a sales report stored procedure
DELIMITER //

CREATE PROCEDURE generate_sales_report(
    IN start_date DATE,
    IN end_date DATE
)
BEGIN
    SELECT
        o.order_id,
        o.order_date,
        c.customer_name,
        SUM(
            oi.quantity * oi.price *
            (1 - oi.discount / 100)
        ) AS total_sales
    FROM orders o
    JOIN customers c
        ON o.customer_id = c.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.status = 'Delivered'
      AND o.order_date BETWEEN start_date AND end_date
    GROUP BY
        o.order_id,
        o.order_date,
        c.customer_name
    ORDER BY o.order_date;
END //

DELIMITER ;
CALL generate_sales_report(
    '2025-01-01',
    '2025-03-31'
);

# Create a function to calculate discounted value
DELIMITER //

CREATE FUNCTION calculate_discounted_value(
    item_quantity INT,
    item_price DECIMAL(10,2),
    item_discount DECIMAL(5,2)
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    DECLARE discounted_value DECIMAL(12,2);

    SET discounted_value =
        item_quantity * item_price *
        (1 - item_discount / 100);

    RETURN discounted_value;
END //

DELIMITER ;
SELECT calculate_discounted_value(2, 1000, 10)
AS discounted_value;

# Create product price audit table
CREATE TABLE product_price_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    change_date DATETIME
);
DELIMITER //

CREATE TRIGGER record_product_price_change
AFTER UPDATE ON products
FOR EACH ROW
BEGIN
    IF OLD.selling_price <> NEW.selling_price THEN

        INSERT INTO product_price_audit (
            product_id,
            old_price,
            new_price,
            change_date
        )
        VALUES (
            OLD.product_id,
            OLD.selling_price,
            NEW.selling_price,
            NOW()
        );

    END IF;
END //

DELIMITER ;
SELECT *
FROM product_price_audit;

# Demonstrate a transaction using START TRANSACTION, COMMIT and ROLLBACK.
SELECT product_id, product_name, stock_quantity
FROM products
WHERE product_id = 1;

START TRANSACTION;

UPDATE products
SET stock_quantity = stock_quantity - 1
WHERE product_id = 1;

SELECT *
FROM products
WHERE product_id = 1;

ROLLBACK;

SELECT product_id, product_name, stock_quantity
FROM products
WHERE product_id = 1;

START TRANSACTION;

UPDATE products
SET stock_quantity = stock_quantity - 1
WHERE product_id = 1;

UPDATE products
SET stock_quantity = stock_quantity + 1
WHERE product_id = 1;

COMMIT;

# Create indexes
-- Index on customer city
CREATE INDEX idx_customer_city
ON customers(city);

-- Index on order date
CREATE INDEX idx_order_date
ON orders(order_date);

-- Index on order status
CREATE INDEX idx_order_status
ON orders(status);

-- Index on product selling price
CREATE INDEX idx_product_selling_price
ON products(selling_price);

-- Index on payment status
CREATE INDEX idx_payment_status
ON payments(payment_status);

SHOW INDEX FROM customers;
SHOW INDEX FROM orders;
SHOW INDEX FROM products;
SHOW INDEX FROM payments;

# Explain customer search query
EXPLAIN
SELECT *
FROM customers
WHERE city = 'Chennai';

EXPLAIN
SELECT *
FROM orders
WHERE order_date BETWEEN '2025-01-01' AND '2025-03-31';

SELECT * FROM categories;

SELECT * FROM retail_analytics_db_summary;