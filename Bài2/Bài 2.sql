create database mini_mart;
use mini_mart;


create table Customers(
	Customer_id int primary key auto_increment,
    Full_name varchar(50) not null,
    Phone varchar(20) not null unique,
    Address varchar(50) not null,
    Customer_type varchar(10) not null -- (Normal/Vip)
);

Create table Products(
	Product_id int primary key auto_increment,
    Product_name varchar(50) not null,
	Category varchar(20) not null,
    Price DECIMAL(18,2) not null CHECK(price >= 0),
    Stock int not null CHECK(stock>=0)
);

Create table Orders(
	Order_id int primary key auto_increment,
    Customer_id int not null,
    foreign key (Customer_id) references Customers(Customer_id),
    Order_date DATE,
    status varchar(15) -- (completed/cancelled)
);

Create table Order_details(
	OrderDetail_id int primary key auto_increment,
    Order_id int not null,
    foreign key (Order_id) references Orders(Order_id),
    Product_id int not null,
    foreign key (Product_id) references Products(Product_id),
    Quantity int not null CHECK(Quantity>=0),
    Total_price DECIMAL(18,2) CHECK(Total_price>=0) not null
);


INSERT INTO Customers (Full_name, Phone, Address, Customer_type) 
VALUES
('Nguyen Van A', '0901000001', 'Hanoi', 'VIP'),
('Tran Thi B', '0901000002', 'Hanoi', 'VIP'),
('Le Van C', '0901000003', 'HCMC', 'Normal'),
('Pham Van D', '0901000004', 'Da Nang', 'Normal'),
('Hoang Thi E', '0901000005', 'Can Tho', 'Normal'),
('Vu Van F', '0901000006', 'Hue', 'Normal'),
('Dang Thi G', '0901000007', 'Hai Phong', 'VIP');


INSERT INTO Products (Product_name, Category, Price, Stock) 
VALUES
('Coca Cola', 'Beverage', 10000, 50),
('Pepsi', 'Beverage', 10000, 40),
('Fanta', 'Beverage', 10000, 0), 
('Lay\'s', 'Snack', 15000, 100),
('Oishi', 'Snack', 5000, 80),
('Poca', 'Snack', 15000, 60),
('KitKat', 'Snack', 20000, 30),
('Pen', 'Stationery', 5000, 200),
('Notebook', 'Stationery', 15000, 150),
('Eraser', 'Stationery', 3000, 100);


INSERT INTO Orders (Customer_id, Order_date, status) 
VALUES
(1, '2026-04-20', 'Completed'),
(2, '2026-04-21', 'Completed'),
(3, '2026-04-22', 'Completed'),
(4, '2026-04-23', 'Completed'),
(5, '2026-04-24', 'Cancelled');


INSERT INTO Order_details (Order_id, Product_id, Quantity, Total_price) 
VALUES
(1, 1, 2, 20000), 
(1, 4, 1, 15000),
(1, 8, 3, 15000),
(2, 2, 1, 10000),
(2, 5, 2, 10000),
(2, 9, 1, 15000),
(3, 6, 1, 15000),
(3, 10, 2, 6000),
(4, 1, 1, 10000),
(4, 7, 1, 20000),
(5, 2, 2, 20000),
(5, 4, 1, 15000);

-- kiem tra dư lieu ban dau cua bảng Products
SELECT * FROM Products;

UPDATE Products
SET Stock = Stock - 5
WHERE Product_id = 1;


SELECT Product_id,  Product_name, stock
FROM Products
WHERE Product_id = 1;



-- BTTH - 02
-- 1
SELECT Product_id, Product_name, Category, Price, Stock 
FROM Products
WHERE category = 'Beverage' and (Price Between 10000 and 50000) and stock > 0;


-- 2.
SELECT * 
FROM Customers
WHERE Full_name LIKE 'Nguyen%' or Address = 'Hanoi';


-- 3.
SELECT o.Order_id, o.Order_date, o.status, c.Full_name
FROM Orders  o
JOIN Customers c ON c.Customer_id = o.Customer_id
ORDER BY o.Order_date DESC;


-- 4.
SELECT c.Full_name, o.Order_date, p.Product_name, ot.Quantity, p.Price
FROM Order_details ot
JOIN Orders o ON o.Order_id = ot.Order_id
JOIN Products p ON p.Product_id = ot.Product_id
JOIN Customers c ON c.Customer_id = o.Customer_id;


-- 5.
SELECT c.Customer_id, c.Full_name , c.phone, Address, c.Customer_type
FROM Customers c
LEFT JOIN Orders o ON c.Customer_id = o.Customer_id
WHERE o.Order_id is null;




SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_details;
