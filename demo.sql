create database demo;
use demo;
create table Products(
 Id int auto_increment primary key,
 productCode varchar(50) not null,
productName varchar(50) not null,
productPrice float not null,
productAmount int not null,
productDescription text,
productStatus varchar(20) not null

);
insert into Products(productCode,productName,productPrice,productAmount,productDescription,productStatus)
values 
('P001', 'iPhone 15', 25000000, 10, 'Điện thoại Apple iPhone 15', 'Available'),
('P002', 'Samsung S24', 20000000, 5, 'Điện thoại Samsung Galaxy S24', 'Available'),
('P003', 'Xiaomi 14', 15000000, 20, 'Điện thoại Xiaomi 14', 'Out of stock'),
('P004', 'Oppo Reno 10', 12000000, 15, 'Điện thoại Oppo Reno 10', 'Available');

create unique index idx_product_code ON Products(productCode);
create Index idx_product_name_price ON Products(productName, productPrice);
explain select * from Products where productCode  = 'P001';
explain select * from Products where productName = 'Iphone 15' and productPrice = '2000000';
create view product_view AS
select productCode,productName,productPrice,productStatus
from Products;
alter view product_view AS
select productCode,productName,productPrice,productStatus,productAmount
from Products;
drop view product_view;
DELIMITER //
CREATE PROCEDURE getAllProducts()
BEGIN
    SELECT * FROM Products;
END //
DELIMITER ;
DELIMITER //
CREATE PROCEDURE addProduct(
    IN pCode VARCHAR(50),
    IN pName VARCHAR(100),
    IN pPrice DECIMAL(12,2),
    IN pAmount INT,
    IN pDescription TEXT,
    IN pStatus VARCHAR(20)
)
BEGIN
    INSERT INTO Products(productCode, productName, productPrice, productAmount, productDescription, productStatus)
    VALUES (pCode, pName, pPrice, pAmount, pDescription, pStatus);
END //
DELIMITER ;
DELIMITER //
CREATE PROCEDURE updateProduct(
    IN pId INT,
    IN pCode VARCHAR(50),
    IN pName VARCHAR(100),
    IN pPrice DECIMAL(12,2),
    IN pAmount INT,
    IN pDescription TEXT,
    IN pStatus VARCHAR(20)
)
BEGIN
    UPDATE Products
    SET productCode = pCode,
        productName = pName,
        productPrice = pPrice,
        productAmount = pAmount,
        productDescription = pDescription,
        productStatus = pStatus
    WHERE Id = pId;
END //
DELIMITER ;
DELIMITER //
CREATE PROCEDURE deleteProduct(IN pId INT)
BEGIN
    DELETE FROM Products WHERE Id = pId;
END //
DELIMITER ;
CALL getAllProducts();
CALL addProduct('P005','Nokia G50',7000000,30,'Điện thoại Nokia G50','Available');
CALL updateProduct(1,'P001','iPhone 15 Pro',28000000,8,'iPhone 15 Pro mới','Available');
CALL deleteProduct(4);
    