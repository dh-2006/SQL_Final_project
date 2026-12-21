<div align="center">

# 🎓 University Course Management System

### A SQL Database Project | MySQL 8.0+

**Designed to manage students, courses, instructors, departments and enrollments.**

![MySQL](https://img.shields.io/badge/Database-MySQL%208.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge)
![Project](https://img.shields.io/badge/Type-Academic%20Project-6C63FF?style=for-the-badge)

*Simple structure • Practical queries • Easy to understand*

</div>

---

## 📌 About the Project

The **University Course Management System** is a database project created to organize the basic academic information of a university. It stores student details, available courses, instructor information, academic departments and student course enrollments.

The main purpose of this project is to practice SQL concepts by creating a relational database and performing different operations on it. The project includes basic queries as well as joins, aggregate functions, subqueries, date functions, the `CASE` expression and a window function.

## ✨ Features

| Feature | What it does |
|---|---|
| 👨‍🎓 Student Records | Stores student personal and enrollment details |
| 📚 Course Records | Maintains course names, departments and credits |
| 🧑‍🏫 Instructor Records | Stores instructor details and salary |
| 🏛️ Department Records | Organizes courses and instructors by department |
| 📝 Enrollments | Connects students with the courses they take |
| 🔎 SQL Queries | Demonstrates CRUD, filtering, joins and advanced SQL |

## 🗂️ Database Design

The project contains five main tables:

1. **Students** — `StudentID`, `FirstName`, `LastName`, `Email`, `BirthDate`, `EnrollmentDate`
2. **Courses** — `CourseID`, `CourseName`, `DepartmentID`, `Credits`
3. **Instructors** — `InstructorID`, `FirstName`, `LastName`, `Email`, `DepartmentID`, `Salary`
4. **Enrollments** — `EnrollmentID`, `StudentID`, `CourseID`, `EnrollmentDate`
5. **Departments** — `DepartmentID`, `DepartmentName`

### 🔗 Relationship Overview

- One department can have many courses.
- One department can have many instructors.
- One student can have many enrollment records.
- One course can have many enrollment records.
- The `Enrollments` table connects `Students` and `Courses` (many-to-many relationship).

```text
Departments ─────< Courses ─────< Enrollments >───── Students
      │
      └──────────< Instructors
```

## 🛠️ Tools & Technologies

- **Database:** MySQL 8.0 or later
- **Language:** SQL
- **Recommended software:** MySQL Workbench
- **Operating system:** Windows / macOS / Linux

## 🚀 How to Run the Project

### Step 1 — Install MySQL
Install MySQL Server 8.0+ and optionally MySQL Workbench.

### Step 2 — Open the SQL files
Open the project folder and locate the two SQL files.

### Step 3 — Create the database and insert sample data
Run this file first:

`University_Course_Management_System.sql`

It creates the database, creates all five tables and inserts sample records.

### Step 4 — Execute the assignment queries
This file contains the CRUD examples and all 16 queries from the project brief.

### Step 5 — Check the results
Execute the SELECT statements and view the output in the MySQL Workbench result grid.

## 🧠 SQL Concepts Covered

- DDL: `CREATE DATABASE`, `CREATE TABLE`, constraints
- DML: `INSERT`, `UPDATE`, `DELETE`
- DQL: `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
- Aggregate functions: `COUNT()`, `AVG()`, `MAX()`
- Grouping: `GROUP BY`, `HAVING`
- Joins: `INNER JOIN`, `LEFT JOIN`
- Subqueries and `DISTINCT`
- Date function: `YEAR()`, `CURDATE()`, `DATE_SUB()`
- String function: `CONCAT()`
- Conditional logic: `CASE`
- Window function: `COUNT() OVER()` for a running total

## 📋 Assignment Query Checklist

- [x] 01. CRUD operations on all tables
- [x] 02. Students enrolled after 2022
- [x] 03. Mathematics department courses (limit 5)
- [x] 04. Course-wise enrollment count (more than 5)
- [x] 05. Students enrolled in both selected courses
- [x] 06. Students enrolled in either selected course
- [x] 07. Average course credits
- [x] 08. Maximum Computer Science instructor salary
- [x] 09. Department-wise enrolled student count
- [x] 10. INNER JOIN — students and courses
- [x] 11. LEFT JOIN — all students and optional courses
- [x] 12. Subquery — courses with more than 10 students
- [x] 13. Extract enrollment year
- [x] 14. Concatenate instructor names
- [x] 15. Running enrollment total
- [x] 16. Senior / Junior label using `CASE`

## 📁 Project Structure

```text
├── University_Course_Management_System.sql
└── README.md
```

## Project Links

Click the links below to open the project video or source code.

- ▶️ [![Watch Project Video](https://img.shields.io/badge/▶️_Watch_Project_Demo-blue?style=for-the-badge)](https://drive.google.com/file/d/12wYDmWXA-IaEQSniPXqjWL-UhmeKYkon/view?usp=sharing)
- 💻 [![Open Source Code](https://img.shields.io/badge/💻_View_Source_Code-green?style=for-the-badge)](https://github.com/dh-2006/SQL_Final_project/blob/main/University_Course_Management_System.sql)

## 📝 Assumptions & Notes

1. The assignment asks for the maximum instructor salary, but the provided **Instructors** fields do not include a salary column. Therefore, `Salary DECIMAL(10,2)` has been added so query 8 can be completed.
2. The assignment's sample data contains only two students and two enrollments. Extra clearly fictional demo records have been added so that the `more than 5` and `more than 10` enrollment queries can return useful results.
3. No instructor-to-course relationship was specified, so the project does not add an extra mapping table.
4. “Students enrolled after 2022” is interpreted as an enrollment date from **1 January 2023 onward**.
5. A student is counted in a department if they are enrolled in at least one course offered by that department.
6. For query 16, a student is labelled **Senior** when their enrollment date is earlier than the date exactly four years before the current date; otherwise, they are labelled **Junior**.
7. The running total in query 15 counts enrollment records in date order. It is not a running count of unique students.

## 👨‍💻 Learning Outcome

Through this project, I practiced how to design related tables, apply primary and foreign keys, insert sample data, and write SQL queries for common database tasks. I also got practical experience with joins, grouping, subqueries, conditional statements and window functions.

---

<div align="center">

### ⭐ Thank you for checking out my project!

**University Course Management System**  
*Built as a SQL learning project.*

</div>

