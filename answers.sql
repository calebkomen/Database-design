CREATE TABLE offices (
    office_id INT PRIMARY KEY,
    city VARCHAR(50),
    phone VARCHAR(20),
    address_line1 VARCHAR(50),
    address_line2 VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    postal_code VARCHAR(15),
    territory VARCHAR(10)
);


SELECT * FROM offices;

-- Write an SQL query to retrieve the checkNumber, paymentDate, and amount from the payments table.
CREATE TABLE payments (
    customerNumber INT,
    checkNumber VARCHAR(50),
    paymentDate DATE,
    amount DECIMAL(10, 2),
    PRIMARY KEY (customerNumber, checkNumber)
);
SELECT checkNumber, paymentDate, amount FROM payments;


-- Write an SQL query to retrieve the orderDate, requiredDate, and status of orders that are currently 'In Process' from the orders table. Sort the results in descending order of orderDate
CREATE TABLE orders (
    orderNumber INT PRIMARY KEY,
    orderDate DATE,
    requiredDate DATE,
    shippedDate DATE,
    status VARCHAR(15),
    comments TEXT,
    customerNumber INT
);
SELECT orderDate, requiredDate, status
FROM orders 
WHERE status = 'In Process'
ORDER BY orderDate DESC;

-- Write a query to display the firstName, lastName, and email of employees whose job title is 'Sales Rep' and order them in descending order of employeeNumber.

CREATE TABLE employees (
    employeeNumber INT PRIMARY KEY,
    lastName VARCHAR(50),
    firstName VARCHAR(50),
    extension VARCHAR(10),
    email VARCHAR(100),
    officeCode VARCHAR(10),
    reportsTo INT,
    jobTitle VARCHAR(50)
);

SELECT firstName, lastName, email
FROM employees
WHERE jobTitle = 'Sales Rep'
ORDER BY employeeNumber DESC;

-- Write a query to fetch the productName and quantityInStock from the products table. Sort the results in ascending order of buyPrice and limit the output to 5 records.

CREATE TABLE products (
    productCode VARCHAR(15) PRIMARY KEY,
    productName VARCHAR(70),
    productLine VARCHAR(50),
    productScale VARCHAR(10),
    productVendor VARCHAR(50),
    productDescription TEXT,
    quantityInStock INT,
    buyPrice DECIMAL(10, 2),
    MSRP DECIMAL(10, 2)
);

SELECT  TOP 5 productName, quantityInStock
FROM products
ORDER BY buyPrice ASC




