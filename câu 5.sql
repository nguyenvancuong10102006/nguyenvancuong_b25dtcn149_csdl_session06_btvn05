-- null không phải giấ trị nó cũng ko pk là 0 mà nghĩa là ko xác định
--  WHERE room_id NOT IN (SELECT room_id FROM Bookings) cấu trúc này se chuyển đổi nó thnahf chuổi so sanhs phủ định với toán tử 
-- mọi phép so sánh với null đều trả về là ko xác định vì where chỉ đi qua khi trả về là true chỉ cần trong bảng có 1 null toàn bộ biểu thức sẽ trả về ko có giá trị
-- thế trong th này ta phải sử dụng LEFT JOIN kết hợp lọc NULL vì nó có hiệu năng tốt vì nó liên hệ giữa hai tập hợp

CREATE DATABASE IF NOT EXISTS cuongca_DB;
USE cuongca_DB;

DROP TABLE IF EXISTS Bookings;
DROP TABLE IF EXISTS Rooms;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    room_id INT NULL
);

INSERT INTO Rooms (room_id, room_name) VALUES 
(1, 'Phòng Deluxe 101'),
(2, 'Phòng Suite 202'),
(3, 'Phòng Standard 303'),
(4, 'Phòng President 404');

INSERT INTO Bookings (room_id) VALUES 
(1), 
(2), 
(NULL);

SELECT 
    r.room_id, 
    r.room_name
FROM 
    Rooms AS r
LEFT JOIN 
    Bookings AS b ON r.room_id = b.room_id
WHERE 
    b.room_id IS NULL;