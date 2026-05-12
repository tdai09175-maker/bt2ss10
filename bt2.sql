CREATE DATABASE bt2;
USE bt2;

-- 1. Thêm AUTO_INCREMENT để ID tự nhảy, thêm cột Phone và Address
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100),
    Age INT,
    Phone VARCHAR(20),
    Address VARCHAR(255),
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500000 DO
        -- Tên bảng phải khớp là Patients
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

-- 2. Gọi procedure
CALL SeedPatients();
 create index Phone_index on Patients(Phone);
 select Phone from Patients;