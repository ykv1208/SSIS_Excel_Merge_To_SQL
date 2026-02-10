USE SSIS;

DROP TABLE task2_maintable;
TRUNCATE TABLE task2_maintable;

IF NOT EXISTS (
    SELECT 1
    FROM sys.tables
    WHERE name = 'task2_maintable'
      AND schema_id = SCHEMA_ID('dbo')
)
BEGIN
    CREATE TABLE dbo.task2_maintable
    (
        id INT,
        name VARCHAR(46) NOT NULL,
        email VARCHAR(46) NOT NULL,
        gender VARCHAR(1) NOT NULL,
        salary INT,
        Joining_date DATE
    );
END;


SELECT *
FROM task2_maintable;

