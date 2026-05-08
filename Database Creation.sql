BEGIN
CREATE DATABASE MiningDashboard;

END;
GO


USE MiningDashboard;
GO

/*
TRUNCATE TABLE TimeSheetEvents
TRUNCATE TABLE Timesheets
*/

CREATE TABLE Timesheets (
DateAdded DATE NOT NULL,
ShutdownCode NVARCHAR(100),
PositionType NVARCHAR(100),
ShiftType NVARCHAR(100),
FRNS NVARCHAR(100),
FullName NVARCHAR(200),

FirstEntryTime DATETIME2,
LastExitTime DATETIME2,


StanddownHours DECIMAL(5,2),
TimesheetHours DECIMAL(5,2),

);

CREATE TABLE TimesheetEvents(
EventID INT PRIMARY KEY IDENTITY(1,1),
LogDate DATE NOT NULL,
FRNS NVARCHAR(100) NOT NULL,
EventTime DATETIME2 NOT NULL,
Direction NVARCHAR(10)

);
GO

BEGIN TRANSACTION;

INSERT INTO	Timesheets(DateAdded, ShutdownCode, 
PositionType, ShiftType, FRNS, FullName, FirstEntryTime, LastExitTime,StanddownHours,TimesheetHours)
VALUES
('2026-02-24','S1', 'Superintendent', 'Day', 'MB1', 'John Doe',  '2026-02-24 09:00:01', '2026-02-24 17:30:33',1.5, 8.5),
('2026-02-25','S2','Supervisor','Day','MB2', 'Jane Doe', '2026-02-25 09:30:54','2026-02-25 16:00:08', 0, 7),
('2026-02-26','S3','Superintendent','Day','MB3', 'James Doe', '2026-02-26 09:00:25','2026-02-26 17:03:34', 1, 8),
('2026-02-26','S3','Supervisor','Night','MB4', 'Alex Doe', '2026-02-26 18:32:43','2026-02-26 23:36:11', 1.5, 5);

INSERT INTO TimesheetEvents(LogDate, FRNS, EventTime, Direction)
VALUES
('2026-02-24', 'MB1', '2026-02-24 09:00:01', 'IN'),
('2026-02-24', 'MB1', '2026-02-24 12:30:43', 'OUT'),
('2026-02-24', 'MB1', '2026-02-24 12:55:01', 'IN'),
('2026-02-24', 'MB1', '2026-02-24 17:30:33', 'OUT'),
('2026-02-25', 'MB2', '2026-02-25 09:30:54', 'IN'),
('2026-02-25', 'MB2', '2026-02-25 12:00:39', 'OUT'),
('2026-02-25', 'MB2', '2026-02-25 12:26:27', 'IN'),
('2026-02-25', 'MB2', '2026-02-25 16:00:08', 'OUT');

COMMIT TRANSACTION;

SELECT * FROM Timesheets
SELECT * FROM TimesheetEvents

BEGIN TRANSACTION;

INSERT INTO Timesheets (DateAdded, ShutdownCode, PositionType, ShiftType, FRNS, FullName, FirstEntryTime, LastExitTime, StanddownHours, TimesheetHours)
VALUES ('2026-02-27', 'S4', 'Technician', 'Day', 'MB5', 'Rodric Doe', '2026-02-27 08:00:00', '2026-02-27 16:30:00', 2, 8);


INSERT INTO TimesheetEvents (LogDate, FRNS, EventTime, Direction)
VALUES ('2026-02-27', 'MB5', '2026-02-27 08:00:00', 'IN'),
       ('2026-02-27', 'MB5', '2026-02-27 12:30:00', 'OUT'),
       ('2026-02-27', 'MB5', '2026-02-27 13:00:00', 'IN'),
       ('2026-02-27', 'MB5', '2026-02-27 04:30:00', 'OUT');

COMMIT TRANSACTION;

ALTER TABLE Timesheets
ADD Email VARCHAR(255);
GO

UPDATE Timesheets
SET Email = 'yourmail@example.com';
GO