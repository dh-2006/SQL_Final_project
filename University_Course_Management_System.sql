CREATE DATABASE IF NOT EXISTS university_course_management;

USE university_course_management;

DROP TABLE IF EXISTS Enrollments;

DROP TABLE IF EXISTS Instructors;

DROP TABLE IF EXISTS Courses;

DROP TABLE IF EXISTS Students;

DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(120) NOT NULL UNIQUE,
    BirthDate DATE NOT NULL,
    EnrollmentDate DATE NOT NULL
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(120) NOT NULL,
    DepartmentID INT NOT NULL,
    Credits TINYINT UNSIGNED NOT NULL,
    CONSTRAINT course_department
        FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID),
    CONSTRAINT course_credits CHECK (Credits BETWEEN 1 AND 6)
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(120) NOT NULL UNIQUE,
    DepartmentID INT NOT NULL,
    Salary DECIMAL(10,2) NOT NULL DEFAULT 30000.00,
    CONSTRAINT instructor_department
        FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    CONSTRAINT enrollment_student
        FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    CONSTRAINT enrollment_course
        FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    CONSTRAINT student_course_unique UNIQUE (StudentID, CourseID)
);

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Information Technology');

INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Aarav', 'Patel', 'aarav.patel@email.com', '2002-03-11', '2023-07-15'),
(4, 'Diya', 'Shah', 'diya.shah@email.com', '2001-11-08', '2023-08-02'),
(5, 'Rohan', 'Mehta', 'rohan.mehta@email.com', '2000-06-19', '2024-01-10'),
(6, 'Mira', 'Desai', 'mira.desai@email.com', '2002-09-27', '2024-07-22'),
(7, 'Kabir', 'Joshi', 'kabir.joshi@email.com', '2001-02-04', '2024-08-05'),
(8, 'Anaya', 'Trivedi', 'anaya.trivedi@email.com', '2003-04-16', '2025-01-12'),
(9, 'Vivaan', 'Rao', 'vivaan.rao@email.com', '2002-12-30', '2025-07-01'),
(10, 'Isha', 'Kapoor', 'isha.kapoor@email.com', '2001-07-14', '2025-08-18'),
(11, 'Dev', 'Parikh', 'dev.parikh@email.com', '2000-10-09', '2026-01-05'),
(12, 'Sara', 'Khan', 'sara.khan@email.com', '2003-08-21', '2026-07-20'),
(13, 'Neil', 'Patel', 'neil.patel@email.com', '2002-05-03', '2026-08-01');

INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4),
(103, 'Database Management', 1, 3),
(104, 'Linear Algebra', 2, 4),
(105, 'Web Development', 3, 3);

INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID, Salary) VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 68000.00),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 72000.00),
(3, 'Neha', 'Sharma', 'neha.sharma@univ.com', 1, 81000.00),
(4, 'Karan', 'Desai', 'karan.desai@univ.com', 3, 64000.00);

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 1, 103, '2023-01-10'),
(4, 3, 101, '2023-07-15'),
(5, 4, 101, '2023-08-02'),
(6, 5, 101, '2024-01-10'),
(7, 6, 101, '2024-07-22'),
(8, 7, 101, '2024-08-05'),
(9, 8, 101, '2025-01-12'),
(10, 9, 103, '2025-07-01'),
(11, 10, 103, '2025-08-18'),
(12, 11, 103, '2026-01-05'),
(13, 12, 102, '2026-07-20'),
(14, 13, 104, '2026-08-01'),
(15, 3, 102, '2024-01-15'),
(16, 4, 103, '2024-02-12'),
(17, 5, 104, '2024-03-10'),
(18, 6, 105, '2024-04-08'),
(19, 7, 103, '2024-05-06'),
(20, 8, 102, '2025-02-14'),
(21, 9, 104, '2025-03-11'),
(22, 10, 105, '2025-04-09'),
(23, 11, 101, '2026-02-10'),
(24, 12, 103, '2026-07-25'),
(25, 13, 105, '2026-08-10');

SELECT * FROM Departments;

SELECT * FROM Students;

SELECT * FROM Courses;

SELECT * FROM Instructors;

SELECT * FROM Enrollments;

USE university_course_management;

INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES (4, 'Physics');

INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES (14, 'Tara', 'Desai', 'tara.desai@email.com', '2003-02-12', '2026-08-15');

INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits)
VALUES (106, 'Applied Physics', 4, 3);

INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID, Salary)
VALUES (5, 'Riya', 'Nair', 'riya.nair@univ.com', 4, 65000.00);

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES (26, 14, 106, '2026-08-16');

SELECT * FROM Departments;

SELECT * FROM Students;

SELECT * FROM Courses;

SELECT * FROM Instructors;

SELECT * FROM Enrollments;

UPDATE Departments SET DepartmentName = 'Applied Physics'
WHERE DepartmentID = 4;

UPDATE Students SET Email = 'tara.updated@email.com'
WHERE StudentID = 14;

UPDATE Courses SET Credits = 4 WHERE CourseID = 106;

UPDATE Instructors SET Salary = 67000.00 WHERE InstructorID = 5;

UPDATE Enrollments SET EnrollmentDate = '2026-08-17'
WHERE EnrollmentID = 26;

DELETE FROM Enrollments WHERE EnrollmentID = 26;

DELETE FROM Instructors WHERE InstructorID = 5;

DELETE FROM Courses WHERE CourseID = 106;

DELETE FROM Students WHERE StudentID = 14;

DELETE FROM Departments WHERE DepartmentID = 4;

SELECT *
FROM Students
WHERE EnrollmentDate >= '2023-01-01'
ORDER BY EnrollmentDate;

SELECT c.CourseID, c.CourseName, c.Credits, d.DepartmentName
FROM Courses c
JOIN Departments d ON d.DepartmentID = c.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
ORDER BY c.CourseID
LIMIT 5;

SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS StudentCount
FROM Courses c
JOIN Enrollments e ON e.CourseID = c.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5
ORDER BY StudentCount DESC;

SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON e.StudentID = s.StudentID
JOIN Courses c ON c.CourseID = e.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON e.StudentID = s.StudentID
JOIN Courses c ON c.CourseID = e.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
ORDER BY s.StudentID;

SELECT ROUND(AVG(Credits), 2) AS AverageCourseCredits
FROM Courses;

SELECT MAX(i.Salary) AS MaximumSalary
FROM Instructors i
JOIN Departments d ON d.DepartmentID = i.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

SELECT d.DepartmentID, d.DepartmentName,
       COUNT(DISTINCT e.StudentID) AS EnrolledStudentCount
FROM Departments d
LEFT JOIN Courses c ON c.DepartmentID = d.DepartmentID
LEFT JOIN Enrollments e ON e.CourseID = c.CourseID
GROUP BY d.DepartmentID, d.DepartmentName
ORDER BY d.DepartmentID;

SELECT s.StudentID, CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
       c.CourseID, c.CourseName, e.EnrollmentDate
FROM Students s
INNER JOIN Enrollments e ON e.StudentID = s.StudentID
INNER JOIN Courses c ON c.CourseID = e.CourseID
ORDER BY s.StudentID, c.CourseID;

SELECT s.StudentID, CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
       c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON e.StudentID = s.StudentID
LEFT JOIN Courses c ON c.CourseID = e.CourseID
ORDER BY s.StudentID;

SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
WHERE s.StudentID IN (
    SELECT e.StudentID
    FROM Enrollments e
    WHERE e.CourseID IN (
        SELECT e2.CourseID
        FROM Enrollments e2
        GROUP BY e2.CourseID
        HAVING COUNT(*) > 10
    )
)
ORDER BY s.StudentID;

SELECT StudentID, FirstName, LastName,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students
ORDER BY EnrollmentYear, StudentID;

SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS InstructorFullName
FROM Instructors
ORDER BY InstructorID;

SELECT e.EnrollmentID, e.StudentID, e.CourseID, e.EnrollmentDate,
       COUNT(*) OVER (
           ORDER BY e.EnrollmentDate, e.EnrollmentID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS RunningEnrollmentTotal
FROM Enrollments e
ORDER BY e.EnrollmentDate, e.EnrollmentID;

SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
               THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students
ORDER BY StudentID;
