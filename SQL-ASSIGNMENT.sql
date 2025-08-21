-- SQL --

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL UNIQUE)


CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Age INT CHECK (Age >= 17),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID))


drop table course;
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID))


    -- 2q

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Computer Science'),
(2, 'Mechanical'),
(3, 'Electrical'),
(4, 'Civil'),
(5, 'Electronics');


INSERT INTO Students (StudentID, Name, Age, DepartmentID )VALUES
(101, 'Revanth', 18, 1),
(102, 'Mahesh', 21, 5),
(103, 'Sumanth', 19, 2),
(104, 'Mastan', 22, 3),
(105, 'Pavan', 20, 4);


INSERT INTO Courses (CourseID, CourseName, DepartmentID) VALUES
(201, 'DBMS', 1),
(202, 'Thermodynamics', 2),
(203, 'Circuits', 3),
(204, 'Structures', 4),
(205, 'AI', 1),
(206, 'Microprocessors', 5);



-- 3q 
SELECT * FROM Students 
WHERE Age > 20;



SELECT C.CourseName 
FROM Courses C
JOIN Departments D ON C.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Computer Science';



 
SELECT S.Name, S.Age 
FROM Students S
JOIN Departments D ON S.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Electronics';




SELECT * FROM Students 
WHERE Age BETWEEN 18 AND 22;


-- 4q

SELECT s.Name, d.DepartmentName
FROM Students s
INNER JOIN Departments d ON s.DepartmentID = d.DepartmentID;



SELECT C.CourseName , d.DepartmentName 
FROM Courses C
LEFT JOIN Departments d ON c.DepartmentID = d.DepartmentID;



SELECT s.Name, c.CourseName
FROM Students s
RIGHT JOIN Courses c ON s.DepartmentID = c.DepartmentID;