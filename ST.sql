-- Chi nhánh miền Bắc
CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- Chi nhánh miền Nam
CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- Chèn dữ liệu mẫu
INSERT INTO Records_North VALUES 
(1, 'Nguyen Van A', 'Flu', '2026-04-28');

INSERT INTO Records_North VALUES 
(2, 'Tran Thi B', 'Cold', '2026-04-29');

-- Chèn dữ liệu miền Nam 
INSERT INTO Records_South VALUES 
(1, 'Le Van C', 'Headache', '2026-05-01');

INSERT INTO Records_South VALUES 
(3, 'Pham Minh D', 'Fever', '2026-05-02');

-- dùng union all để gộp dl cột ảo 
CREATE VIEW National_Record_View AS
SELECT *, 'North' AS Branch_Name FROM Records_North
UNION ALL
SELECT *, 'South' AS Branch_Name FROM Records_South;

SELECT * FROM National_Record_View;