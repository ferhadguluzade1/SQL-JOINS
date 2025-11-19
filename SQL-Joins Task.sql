CREATE DATABASE UniversityDB;
USE UniversityDB;

CREATE TABLE  Faculties(
	FacultyID INT IDENTITY(1,1) PRIMARY KEY,
	FacultyName VARCHAR(100) NOT NULL,
	DeanName VARCHAR(100)
);

CREATE TABLE Students(
	StudentID INT IDENTITY(1,1) PRIMARY KEY,
	FirstName VARCHAR(50) NOT NULL,
	LastName VARCHAR(50) NOT NULL,
	FacultyID INT,
	FOREIGN KEY(FacultyID) REFERENCES Faculties(FacultyID) ON DELETE SET NULL,
	EnrollmentYear INT
);

CREATE TABLE Courses(
	CourseID INT IDENTITY(1,1) PRIMARY KEY,
	CourseName VARCHAR(100) NOT NULL,
	Credits INT,
	FacultyID INT,
	FOREIGN KEY(FacultyID) REFERENCES Faculties(FacultyID) ON DELETE SET NULL
);

CREATE TABLE Grades(
	GradeID INT IDENTITY(1,1) PRIMARY KEY,
	StudentID INT,
	FOREIGN KEY(StudentID) REFERENCES Students(StudentID) ON DELETE SET NULL,
	CourseID INT,
	FOREIGN KEY(CourseID) REFERENCES Courses(CourseID) ON DELETE SET NULL,
	Grade DECIMAL(4,2),
	Semester VARCHAR(20)
);

INSERT INTO Faculties(FacultyName)
VALUES
('Computer Sciences'),
('Mathematics'),
('Pyshics'),
('Chemistry');

INSERT INTO Students(FirstName,LastName,FacultyID,EnrollmentYear)
VALUES
('Ferhad', 'Guluzade',1,2023),
('Nihad','Gasimov',1,2023),
('Eli', 'Ehmedov',2,2024),
('Nadir', 'Elizade', 2, 2024),
('Qerib', 'Mustafali', 3,2020),
('Nigar', 'Calalova',3,2022),
('Serdar', 'Bayramli', 4,2020),
('Gunel', 'Mustafali',NULL,2019);

INSERT INTO Courses(CourseName,Credits, FacultyID)
VALUES
('Biology',10,1),
('History',4,2),
('Geography',6,2),
('Literature',6,3),
('Art',8,3),
('Technology',4,4);

INSERT INTO Grades(StudentID, CourseID, Grade, Semester)
VALUES
(1,1,85.50,'2023 Payiz'),
(2,1,90.00,'2023 Payiz'),
(3,3,78.00,'2024 Yaz'),
(4,2,88.50,'2024 Yaz'),
(5,4,92.00,'2020 Payiz'),
(6,5,81.00,'2022 Payiz'),
(7,6,75.00,'2020 Yaz');

--Query 1:
SELECT FirstName, LastName, CourseName, Grade 
From Students, Courses, Grades 
WHERE Grade>80 ORDER BY Grade DESC;
--Query 2:
SELECT FirstName, LastName 
From Students 
WHERE FacultyID=1 AND EnrollmentYear = 2022;

--JOIN 1:
SELECT	s.FirstName,
		s.LastName, 
		c.CourseName, 
		g.Grade, 
		f.FacultyName 
FROM	Grades g
INNER JOIN Students s ON s.StudentID= g.StudentID
INNER JOIN Courses c ON c.CourseID = g.CourseID
INNER JOIN Faculties f ON f.FacultyID=s.FacultyID;
--JOIN 2:
SELECT	s.FirstName,
		s.LastName,
		c.CourseName,
		g.Grade,
		f.FacultyName
FROM	Students s
INNER JOIN Faculties f ON f.FacultyID=s.FacultyID
LEFT JOIN Grades g ON g.StudentID=s.StudentID
LEFT JOIN Courses c ON c.CourseID = g.CourseID
--JOIN 3:
SELECT	c.CourseName,
		s.FirstName,
		s.LastName,
		g.Grade
FROM	Courses c
LEFT JOIN Grades g ON g.CourseID=c.CourseID
LEFT JOIN Students s ON s.StudentID=g.StudentID