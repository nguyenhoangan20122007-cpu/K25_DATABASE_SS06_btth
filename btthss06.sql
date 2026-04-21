-- 1. TẠO BẢNG
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100)
);

CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(100),
    star_rating INT
);

CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    status VARCHAR(20),
    total_price INT
);
-- 2. DỮ LIỆU MẪU
-- Users
INSERT INTO Users VALUES
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(3, 'Le Van C');

-- Hotels
INSERT INTO Hotels VALUES
(1, 'Hotel 5 Sao A', 5),
(2, 'Hotel 4 Sao B', 4),
(3, 'Hotel 3 Sao C', 3);

-- Bookings
-- User 1 (VIP 5 sao + 4 sao)
INSERT INTO Bookings (user_id, hotel_id, status, total_price) VALUES
(1, 1, 'COMPLETED', 20000000),
(1, 1, 'COMPLETED', 20000000),
(1, 1, 'COMPLETED', 15000000), 

(1, 2, 'COMPLETED', 30000000),
(1, 2, 'COMPLETED', 25000000),  

-- User 2 (không đạt do thấp)
(2, 1, 'COMPLETED', 10000000),
(2, 1, 'COMPLETED', 15000000),

-- User 3 (có dữ liệu lỗi)
(3, 1, 'COMPLETED', -2000000), 
(3, 1, 'CANCELLED', 50000000);

--  QUERY CHÍNH
SELECT 
    u.user_name,
    h.star_rating,
    SUM(b.total_price) AS total_spent
FROM Users u
JOIN Bookings b 
    ON u.user_id = b.user_id
JOIN Hotels h 
    ON b.hotel_id = h.hotel_id
WHERE 
    b.status = 'COMPLETED'    
    AND b.total_price > 0    
GROUP BY 
    u.user_id,
    u.user_name,
    h.star_rating
HAVING 
    SUM(b.total_price) > 50000000  
ORDER BY 
    h.star_rating DESC,          
    total_spent DESC;              