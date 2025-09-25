
CREATE DATABASE University;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DateOfBirth DATE,
    Gender VARCHAR(10),
    Address VARCHAR(100),
    PhoneNumber VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    CourseCode VARCHAR(20),
    Department VARCHAR(100),
    Credits INT
);

CREATE TABLE Professors (
    ProfessorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DateOfBirth DATE,
    Gender VARCHAR(10),
    Address VARCHAR(100),
    PhoneNumber VARCHAR(20),
    Email VARCHAR(100),
    Department VARCHAR(100)
);

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100),
    HeadOfDepartment INT
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

CREATE TABLE Grades (
    GradeID INT PRIMARY KEY,
    EnrollmentID INT,
    Grade VARCHAR(10),
    FOREIGN KEY (EnrollmentID) REFERENCES Enrollments(EnrollmentID)
);
CREATE TABLE Semester (
    SemesterID INT PRIMARY KEY,
    SemesterName VARCHAR(50),
    StartDate DATE,
    EndDate DATE
);

CREATE TABLE Classroom (
    ClassroomID INT PRIMARY KEY,
    ClassroomName VARCHAR(50),
    Building VARCHAR(50),
    Capacity INT
);

CREATE TABLE Exams (
    ExamID INT PRIMARY KEY,
    CourseID INT,
    ExamDate DATE,
    ExamRoom VARCHAR(50),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

CREATE TABLE Staff (
    StaffID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DateOfBirth DATE,
    Gender VARCHAR(10),
    Address VARCHAR(100),
    PhoneNumber VARCHAR(20),
    Email VARCHAR(100),
    Department VARCHAR(100)
);

CREATE TABLE Library (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    PublicationYear INT,
    ISBN VARCHAR(20),
    Department VARCHAR(100),
    Availability VARCHAR(20)
);

CREATE TABLE StudentActivities (
    ActivityID INT PRIMARY KEY,
    ActivityName VARCHAR(100),
    Description VARCHAR(200),
    StudentID INT,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);

CREATE TABLE FinancialAids (
    AidID INT PRIMARY KEY,
    StudentID INT,
    AidType VARCHAR(50),
    Amount DECIMAL(10, 2),
    ApplicationDate DATE,
    ApprovalStatus VARCHAR(20),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);
-- Insert data into Students table
INSERT INTO Students (StudentID, FirstName, LastName, DateOfBirth, Gender, Address, PhoneNumber, Email)
VALUES (1, 'John', 'Doe', '1990-01-15', 'Male', '123 Main St', '123-456-7890', 'john.doe@example.com');

-- Insert data into Courses table
INSERT INTO Courses (CourseID, CourseName, CourseCode, Department, Credits)
VALUES (101, 'Introduction to Computer Science', 'CS101', 'Computer Science', 3);

-- Insert data into Professors table
INSERT INTO Professors (ProfessorID, FirstName, LastName, DateOfBirth, Gender, Address, PhoneNumber, Email, Department)
VALUES (201, 'Jane', 'Smith', '1985-05-20', 'Female', '456 Oak St', '987-654-3210', 'jane.smith@example.com', 'Computer Science');

-- Insert data into Departments table
INSERT INTO Departments (DepartmentID, DepartmentName, HeadOfDepartment)
VALUES (1, 'Computer Science', 201);

-- Insert data into Enrollments table
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES (301, 1, 101, '2023-01-05');

-- Insert data into Grades table
INSERT INTO Grades (GradeID, EnrollmentID, Grade)
VALUES (401, 301, 'A');

-- Insert data into Semester table
INSERT INTO Semester (SemesterID, SemesterName, StartDate, EndDate)
VALUES (1, 'Spring 2023', '2023-01-01', '2023-05-31');

-- Insert data into Classroom table
INSERT INTO Classroom (ClassroomID, ClassroomName, Building, Capacity)
VALUES (501, 'Room 101', 'Science Building', 30);

-- Insert data into Exams table
INSERT INTO Exams (ExamID, CourseID, ExamDate, ExamRoom)
VALUES (601, 101, '2023-03-15', 'Room 101');

-- Insert data into Staff table
INSERT INTO Staff (StaffID, FirstName, LastName, DateOfBirth, Gender, Address, PhoneNumber, Email, Department)
VALUES (701, 'Michael', 'Johnson', '1980-08-10', 'Male', '789 Pine St', '555-123-4567', 'michael.johnson@example.com', 'Administration');

-- Insert data into Library table
INSERT INTO Library (BookID, Title, Author, PublicationYear, ISBN, Department, Availability)
VALUES (801, 'Introduction to SQL', 'John Doe', 2020, '123-456-789', 'Computer Science', 'Available');

-- Insert data into StudentActivities table
INSERT INTO StudentActivities (ActivityID, ActivityName, Description, StudentID)
VALUES (901, 'Chess Club', 'Weekly chess tournaments', 1);

-- Insert data into FinancialAids table
INSERT INTO FinancialAids (AidID, StudentID, AidType, Amount, ApplicationDate, ApprovalStatus)
VALUES (1001, 1, 'Scholarship', 5000.00, '2023-01-20', 'Approved');

--Inner Join between Students and Enrollments

SELECT Students.*, Enrollments.CourseID, Enrollments.EnrollmentDate
FROM Students
INNER JOIN Enrollments ON Students.StudentID = Enrollments.StudentID;

--Left Join between Students and FinancialAids
SELECT Students.*, FinancialAids.AidType, FinancialAids.Amount
FROM Students
LEFT JOIN FinancialAids ON Students.StudentID = FinancialAids.StudentID;

-- Left Join between Enrollments, Students, and Course
SELECT Enrollments.EnrollmentID, Students.FirstName, Students.LastName, Courses.CourseName
FROM Enrollments
LEFT JOIN Students ON Enrollments.StudentID = Students.StudentID
LEFT JOIN Courses ON Enrollments.CourseID = Courses.CourseID;

-- Left Join between StudentActivities, Students, and Activities
SELECT Students.FirstName, Students.LastName, StudentActivities.ActivityName, StudentActivities.Description
FROM Students
LEFT JOIN StudentActivities ON Students.StudentID = StudentActivities.StudentID;


select * from students
select * from Classroom
select * from Departments
select * from Courses
select * from  Enrollments
select * from Exams
select * from FinancialAids
select * from Professors
