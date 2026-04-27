CREATE DATABASE food_marketing;
USE food_marketing;

CREATE TABLE restaurants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(255) NOT NULL,
    address VARCHAR(255) NOT NULL,
    district VARCHAR(100) NOT NULL,
    rating DECIMAL(2,1) NOT NULL
);

INSERT INTO restaurants (restaurant_name, address, district, rating) VALUES
('Bún Bò A', '123 Lê Lợi', 'Quận 1', 4.5),
('Phở Bò B', '45 Nguyễn Huệ', 'Quận 1', 3.2),
('Cơm Tấm C', '78 Trần Hưng Đạo', 'Quận 3', 4.8),
('Hủ Tiếu D', '12 Võ Văn Tần', 'Quận 3', 2.9),
('Gà Rán E', '99 Điện Biên Phủ', 'Quận 5', 4.7),
('Lẩu F', '55 Pasteur', 'Quận 1', 4.1),
('Bánh Mì G', '10 Nguyễn Trãi', 'Quận 3', 3.5);

SELECT restaurant_name, address, rating
FROM restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3')
	AND rating > 4.0;