CREATE DATABASE Cinema_management;
USE Cinema_management;

CREATE TABLE Movies (
	movie_id VARCHAR(5) PRIMARY KEY ,
    title VARCHAR(100) NOT NULL UNIQUE,
    duration INT NOT NULL,
    category VARCHAR(50)
);
CREATE TABLE Showtimes (
	show_id VARCHAR(5) PRIMARY KEY ,
    movie_id VARCHAR(5),
    room_name VARCHAR(50) NOT NULL,
    start_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL,
	FOREIGN KEY (movie_id) REFERENCES Movies(movie_id)
); 
CREATE TABLE Customers (
	customers_id VARCHAR(5) PRIMARY KEY ,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);
CREATE TABLE Tickets (
	ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    show_id VARCHAR(5),
    customers_id VARCHAR(5),
    seat_number VARCHAR(10) NOT NULL,
    status VARCHAR(20)  ,
    FOREIGN KEY (show_id) REFERENCES Showtimes(show_id),
    FOREIGN KEY (customers_id) REFERENCES Customers(customers_id)
);

INSERT INTO Movies 
VALUE 
('M01','Avatar 2','190','Hành động'),
('M02','Jocker','120','Tâm lý'),
('M03','Toy Story 4','100','Hoạt hình'),
('M04','Interstellar','169','Khoa học');

INSERT INTO Showtimes 
VALUE 
('S01', 'M01', 'Cinema 01', '2025-10-01 19:00:00', '120000.00'),
('S02', 'M02', 'Cinema 02', '2025-10-01 20:00:00', '90000.00'),
('S03', 'M03', 'Cinema 01', '2025-10-02 09:00:00', '80000.00'),
('S04', 'M04', 'Cinema 03', '2025-10-02 14:00:00', '150000.00');

INSERT INTO Customers 
VALUE 
('C01', 'Nguyễn Văn An', 'an.nv@gmail.com', '0911111111'),
('C02', 'Nguyễn Thị Mai', 'mai.nt@gmail.com', '0922222222'),
('C03', 'Trần Quang Hải', 'hai.tq@gmail.com', '0933333333');

INSERT INTO Tickets 
VALUE 
('1', 'S01', 'C01', 'A01', 'Booked'),
('2', 'S02', 'C02', 'B05', 'Booked'),
('3', 'S01', 'C03', 'A02', 'Cancelled'),
('4', 'S04', 'C01', 'C10', 'Booked'),
('5', 'S03', 'C02', 'D01', 'Booked');

UPDATE Showtimes
SET ticket_price = ticket_price * 1.1
WHERE show_id = 'S01';

UPDATE Customers 
SET phone = '0988888888'
WHERE full_name = 'Nguyễn Văn An';

DELETE FROM Tickets 
WHERE Status = 'Cancelled';

SELECT *
FROM Movies
WHERE duration > '120';

SELECT full_name,email
FROM Customers
WHERE full_name LIKE 'Mai';

SELECT show_id, room_name, start_time
FROM Showtimes
ORDER BY start_time DESC;

SELECT *
FROM Showtimes
ORDER BY ticket_price DESC
LIMIT 3;

SELECT title, duration
FROM Movies
LIMIT 2 OFFSET 1;
	