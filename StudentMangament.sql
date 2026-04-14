CREATE DATABASE studentmangement;

USE studentmangement;

CREATE TABLE Students(StudentID INT PRIMARY KEY,
					  Name VARCHAR(50),
                      Gender VARCHAR(10),
                      Age INT,
                      Grade CHAR,
                      MathScore INT,
                      ScienceScore INT,
                      EnglishScore INT);

INSERT INTO Students (StudentID, Name, Gender, Age, Grade, MathScore, ScienceScore, EnglishScore) VALUES
(1, 'Amit', 'Male', 18, 'A', 85, 78, 82),
(2, 'Sneha', 'Female', 17, 'B', 72, 75, 80),
(3, 'Rahul', 'Male', 18, 'A', 90, 88, 85),
(4, 'Priya', 'Female', 17, 'C', 65, 70, 68),
(5, 'Kiran', 'Male', 19, 'B', 78, 82, 79),
(6, 'Anjali', 'Female', 18, 'A', 88, 91, 87),
(7, 'Vikram', 'Male', 17, 'B', 74, 76, 72),
(8, 'Divya', 'Female', 18, 'A', 92, 89, 94),
(9, 'Rohit', 'Male', 19, 'C', 60, 65, 62),
(10, 'Pooja', 'Female', 17, 'B', 75, 78, 77),
(11, 'Arjun', 'Male', 18, 'A', 86, 84, 83),
(12, 'Meena', 'Female', 19, 'B', 79, 81, 80),
(13, 'Suresh', 'Male', 18, 'C', 68, 66, 70),
(14, 'Kavya', 'Female', 17, 'A', 91, 93, 89),
(15, 'Manoj', 'Male', 19, 'B', 73, 71, 75),
(16, 'Lakshmi', 'Female', 18, 'A', 89, 92, 90),
(17, 'Naveen', 'Male', 17, 'C', 67, 69, 65),
(18, 'Swathi', 'Female', 18, 'B', 76, 80, 78),
(19, 'Teja', 'Male', 19, 'A', 87, 85, 88),
(20, 'Harika', 'Female', 17, 'A', 93, 90, 92);
                      
-- Show all student details --
SELECT * FROM Students;

-- Average score in each subject --
SELECT AVG(MathScore) AS Avg_MathScore, AVG(ScienceScore) AS Avg_ScienceScore,
AVG(EnglishScore) As Avg_EnglishScore 
FROM Students;

-- Top performer(highest total score) --
SELECT StudentID,Name,(MathScore+ScienceScore+EnglishScore) AS TotalScore 
FROM Students
ORDER BY TotalScore DESC
LIMIT 1;

-- Count students per grade --
SELECT Grade,COUNT(*) AS Grade_count
FROM Students
GROUP BY Grade;

-- Avg score by gender --
SELECT Gender,
       AVG(MathScore) AS Avg_MathScore,
       AVG(ScienceScore) AS Avg_ScienceScore,
       AVG(EnglishScore) AS Avg_EnglishScore
FROM Students
GROUP BY Gender;

-- Students with Math > 80
SELECT StudentID,Name,MathScore
FROM Students
WHERE MathScore > 80;

-- Update a student's grade
UPDATE Students
SET Grade = 'A'
WHERE StudentID = 1;
                      
                       
