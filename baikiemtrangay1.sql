CREATE DATABASE GymManagement;
USE GymManagement;

CREATE TABLE Members (
    member_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    membership_type VARCHAR(50) NOT NULL,
    join_date DATE NOT NULL
);

CREATE TABLE Trainers (
    trainer_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialty VARCHAR(100) NOT NULL,
    experience INT NOT NULL,
    salary DECIMAL(12,2) NOT NULL
);

CREATE TABLE Classes (
    class_id VARCHAR(5) PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL UNIQUE,
    trainer_id VARCHAR(5) NOT NULL,
    schedule_time DATETIME NOT NULL,
    max_capacity INT NOT NULL,
    fee DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id)
);

CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    class_id VARCHAR(5) NOT NULL,
    member_id VARCHAR(5) NOT NULL,
    status VARCHAR(20) NOT NULL,
    enroll_date DATE NOT NULL,
    FOREIGN KEY (class_id) REFERENCES Classes(class_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    UNIQUE (class_id, member_id)
);

INSERT INTO Members (member_id, full_name, email, phone, membership_type, join_date) VALUES
('M01', 'Nguyễn Văn An', 'an.nguyen@gmail.com', '0912345678', 'Premium', '2025-01-15'),
('M02', 'Trần Thị Bình', 'binh.tran@gmail.com', '0987654321', 'VIP', '2025-02-20'),
('M03', 'Lê Hoàng Cường', 'cuong.le@gmail.com', '0978123456', 'Basic', '2025-03-10'),
('M04', 'Phạm Minh Dũng', 'dung.pham@gmail.com', '0909876543', 'Premium', '2025-04-05');

INSERT INTO Trainers (trainer_id, full_name, specialty, experience, salary) VALUES
('T01', 'Coach Alex', 'Strength Training', 8, 25000000.00),
('T02', 'Huấn luyện viên Lan', 'Yoga & Pilates', 6, 18000000.00),
('T03', 'Coach Minh', 'Functional Fitness', 10, 30000000.00);

INSERT INTO Classes (class_id, class_name, trainer_id, schedule_time, max_capacity, fee) VALUES
('C01', 'Morning Strength', 'T01', '2025-11-10 06:30:00', 20, 150000.00),
('C02', 'Yoga Flow', 'T02', '2025-11-10 17:30:00', 15, 120000.00),
('C03', 'HIIT Burn', 'T03', '2025-11-11 18:00:00', 18, 180000.00),
('C04', 'Power Lifting', 'T01', '2025-11-12 07:00:00', 12, 200000.00);

INSERT INTO Enrollments (class_id, member_id, status, enroll_date) VALUES
('C01', 'M01', 'Confirmed', '2025-11-01'),
('C02', 'M02', 'Confirmed', '2025-11-02'),
('C01', 'M03', 'Canceled', '2025-11-03'),
('C04', 'M01', 'Confirmed', '2025-11-05'),
('C03', 'M04', 'Pending', '2025-11-06');

UPDATE Classes 
SET fee = fee * 1.2 
WHERE class_name = 'HIIT Burn';
UPDATE Members SET membership_type = 'VIP Elite'
WHERE member_id = 'M02';
DELETE FROM Enrollments 
WHERE status = 'Canceled';

ALTER TABLE Classes
ADD CONSTRAINT chk_fee 
CHECK (fee >= 0);

ALTER TABLE Enrollments 
MODIFY COLUMN status VARCHAR(20)
DEFAULT 'Pending';

ALTER TABLE Members 
ADD COLUMN gender VARCHAR(10) 
AFTER full_name;

SELECT * FROM Classes 
JOIN Trainers ON Classes.trainer_id = Trainers.trainer_id 
WHERE specialty LIKE '%Strength%' OR specialty LIKE '%Fitness%';

SELECT full_name, email
FROM Members 
WHERE full_name LIKE '%n%';

SELECT class_id, class_name, schedule_time 
FROM Classes 
ORDER BY schedule_time ASC;

SELECT * FROM Classes
ORDER BY fee ASC 
 LIMIT 3;

SELECT class_name, specialty FROM Classes 
JOIN Trainers ON Classes.trainer_id = Trainers.trainer_id 
LIMIT 2 OFFSET 1;

UPDATE Classes SET fee = fee * 0.85 WHERE HOUR(schedule_time) < 12;

UPDATE Members SET full_name = UPPER(full_name);

DELETE FROM Enrollments WHERE class_id IN (SELECT class_id FROM Classes WHERE fee = 0);
DELETE FROM Classes WHERE fee = 0;

SELECT E.enrollment_id, M.full_name, C.class_name, T.full_name AS trainer_full_name
FROM Enrollments E
JOIN Members M ON E.member_id = M.member_id
JOIN Classes C ON E.class_id = C.class_id
JOIN Trainers T ON C.trainer_id = T.trainer_id
WHERE E.status = 'Confirmed';

SELECT C.class_name, C.schedule_time 
FROM Classes C 
LEFT JOIN Enrollments E ON C.class_id = E.class_id;

SELECT status, COUNT(*) AS total_enrollments FROM Enrollments GROUP BY status;

SELECT M.full_name, COUNT(E.enrollment_id) AS enrollment_count
FROM Members M
JOIN Enrollments E ON M.member_id = E.member_id
GROUP BY M.member_id, M.full_name
HAVING COUNT(E.enrollment_id) >= 2;

SELECT * FROM Classes WHERE fee < (SELECT AVG(fee) FROM Classes);

SELECT M.full_name, M.membership_type 
FROM Members M
JOIN Enrollments E ON M.member_id = E.member_id
JOIN Classes C ON E.class_id = C.class_id
WHERE C.class_name = 'Morning Strength';

SELECT * FROM Classes 
WHERE schedule_time >= '2025-11-01 00:00:00' AND schedule_time <= '2025-11-30 23:59:59';