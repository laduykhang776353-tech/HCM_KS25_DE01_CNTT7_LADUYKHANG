CREATE DATABASE SalesManagement;

USE SalesManagement;

-- TẠO BẢNG SẢN PHẨM
CREATE TABLE Products (
	Product_Id INT PRIMARY KEY AUTO_INCREMENT,
    Product_Name VARCHAR(100),
    Manufacturer VARCHAR(100),		-- hãng sản xuất
    Price DECIMAL(10, 2),			-- đơn giá
    Stock_Quantity INT             -- số lượng hàng tồn kho
);

-- TẠO BẢNG NGƯỜI DÙNG
CREATE TABLE Customers (
	Customer_id INT PRIMARY KEY,
    Full_name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    Address VARCHAR(100)
);

-- TAOH BẢNG ORDER
CREATE TABLE Orders (
	Order_id INT PRIMARY KEY,
    Order_date DATE,
    Total DECIMAL(10, 2),
    Customer_id INT ,
    
    FOREIGN KEY (Customer_id) REFERENCES Customers (Customer_id)
);

-- TẠO BẢNG Order_Detail
CREATE TABLE Order_Detail (
	Order_id INT,
    Product_Id INT,
    Quantity INT,
    PriceAtOrder DECIMAL(10, 2),
    
    PRIMARY KEY (Order_id, Product_Id),
    FOREIGN KEY (Order_id) REFERENCES Orders (Order_id),
    FOREIGN KEY (Product_Id) REFERENCES Products (Product_id)
);

-- THÊM CỘT GHI CHÚ
ALTER TABLE Orders
ADD Note TEXT;

-- ĐỔI TÊN CỘT HÃNG SẢN XUẤT THÀNH NHÀ SẢN XUẤT
ALTER TABLE Products
CHANGE Manufacturer Nha_San_Xuat VARCHAR(100);

-- XÓA BẢNG 
-- DROP TABLE Order_Detail;
-- DROP TABLE Orders;

-- THÊM THÔNG TIN CHO PRODUCTS
INSERT INTO Products 
VALUES
(1, 'Laptop Lenovo', 'Lenovo', 30000000, 10),
(2, 'iPhone 16', 'Apple', 26000000, 16),
(3, 'Bàn phím cơ', 'Razer', 1500000, 50),
(4, 'Màn hình LG', 'LG', 5000000, 12),
(5, 'Chuột Logitech','Logitech', 500000, 50);

-- THÊM THÔNG TIN CHO CUSTOMER
INSERT INTO Customers 
VALUES
(1, 'La Duy Khang', 'laduykhang776353@gmail.com', '0931268446', 'HCM'),
(2, 'Nguyen Minh Tuan', 'minhtuan@gmail.com', '0123456789', 'NT'),
(3, 'Ta Ngoc Phuc', 'phuc@gmail.com', '1234567899', 'HCM'),
(4, 'Nguyen Duc Huy', 'huy@gmail.com', '9187364811', 'HCM'),
(5, 'Dang Thanh Dat', 'dat@gmail.com', '9876543219', 'BP');

-- theem thoong tin cho orders
INSERT INTO Orders
VALUES
(1, '2025-04-01', 25000000, 1, NULL),
(2, '2025-04-02', 20000000, 2, NULL),
(3, '2025-04-03', 500000, 3, NULL),
(4, '2025-04-04', 1500000, 4, NULL),
(5, '2025-04-05', 4000000, 5, NULL);

-- THEM THONG TIN CHO ORDER_DETAIL
INSERT INTO Order_Detail 
VALUES
(1, 2, 1, 25000000),
(2, 1, 1, 20000000),
(3, 3, 1, 500000),
(4, 4, 1, 1500000),
(5, 5, 1, 4000000);

-- TANG GIA BAN 10% CHO HANG APPLE
UPDATE Products 
SET Price = Price * 1.1
WHERE Nha_San_Xuat = 'Apple';

-- XOA KHACH HANGF KHONG CO SDT
DELETE FROM Customers
WHERE Phone IS NULL;

-- TRUY VAN DU LIEU
-- TIM TAT CA SAN PHAM TU 10 DEN 20 tr 
SELECT * FROM Products
WHERE Price BETWEEN 10000000 AND 20000000;

-- LIET KE DANH SACH HANG CO MA LA DH001
SELECT * FROM Orders 
WHERE Order_id = 'DH001';

-- TIM MA DONW HANG VAF NGAY DAT HANG CUA KHACH OW TPHCM
SELECT O.Order_id, O.Order_date
FROM Orders O 
JOIN Customers C ON O.Customer_id = C.Customer_id
WHERE C.Address = 'HCM';