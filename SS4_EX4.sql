CREATE DATABASE SS3_EX4;
USE SS3_EX4;

-- Cấu trúc bảng đơn hàng hiện tại
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
    IsDeleted TINYINT(1) DEFAULT 0
) ENGINE=INNODB DEFAULT CHARSET=utf8mb4;

-- 2. Dữ liệu thực tế: đơn hàng hoàn thành công và đơn hàng bị huỷ
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyễn Văn A', '2023-10-12', 950000, 'Completed'),
('Khánh Hàng VIP', '2023-09-15', 1200000, 'Canceled'), -- "Rác" cần xử lý
('Trần Thị B', '2023-05-25', 300000, 'Canceled'), -- "Rác" cần xử lý
('Lê Văn C', '2024-01-05', 850000, 'Completed');

-- 3. Vấn đề truy vấn chính:
-- "Khi tính đơn hàng 'Hoàn thành', hệ thống vẫn phải quét qua dòng đơn 'Huỷ'
SELECT * FROM ORDERS 
WHERE Status = 'Completed'
AND IsDeleted = 0;
-- Xoa mem
UPDATE ORDERS 
SET IsDeleted = 1
WHERE Status = 'Canceled';
-- Xoa cung
DELETE FROM ORDERS WHERE Status = 'Canceled';