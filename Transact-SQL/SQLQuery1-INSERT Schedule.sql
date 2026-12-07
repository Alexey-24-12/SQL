--SQLQuery1-INSERT Schedule.sql
USE PV_522_Import;
SET DATEFIRST 1;	--Первый день недели - Понедельник
SET LANGUAGE RUSSIAN;

--DELETE FROM Schedule;	--Удаляет все записи из таблицы с Расписанием

DECLARE @group				AS	INT		=(SELECT group_id			FROM Groups			WHERE group_name=N'PV_522');
--DECLARE @discipline			AS	SMALLINT=(SELECT discipline_id		FROM Disciplines	WHERE discipline_name LIKE N'%Основы Информационных технологий');
--DECLARE @number_of_lessons	AS	TINYINT	=(SELECT number_of_lessons	FROM Disciplines	WHERE discipline_name LIKE N'%Основы Информационных технологий');
--DECLARE @discipline			AS	SMALLINT=(SELECT discipline_id		FROM Disciplines	WHERE discipline_name LIKE N'%Основы программирования на языке С++');
--DECLARE @number_of_lessons	AS	TINYINT	=(SELECT number_of_lessons	FROM Disciplines	WHERE discipline_name LIKE N'%Основы программирования на языке С++');
--DECLARE @discipline			AS	SMALLINT=(SELECT discipline_id		FROM Disciplines	WHERE discipline_name LIKE N'%Конфигурирование Windows 10');
--DECLARE @number_of_lessons	AS	TINYINT	=(SELECT number_of_lessons	FROM Disciplines	WHERE discipline_name LIKE N'%Конфигурирование Windows 10');
--DECLARE @discipline			AS	SMALLINT=(SELECT discipline_id		FROM Disciplines	WHERE discipline_name LIKE N'%Объектно-ориентированное программирование с использованием языка C++');
--DECLARE @number_of_lessons	AS	TINYINT	=(SELECT number_of_lessons	FROM Disciplines	WHERE discipline_name LIKE N'%Объектно-ориентированное программирование с использованием языка C++');
--DECLARE @discipline			AS	SMALLINT=(SELECT discipline_id		FROM Disciplines	WHERE discipline_name LIKE N'%Объектно-ориентированное проектирование. Язык UML и паттерны проектирования');
--DECLARE @number_of_lessons	AS	TINYINT	=(SELECT number_of_lessons	FROM Disciplines	WHERE discipline_name LIKE N'%Объектно-ориентированное проектирование. Язык UML и паттерны проектирования');
--DECLARE @discipline			AS	SMALLINT=(SELECT discipline_id		FROM Disciplines	WHERE discipline_name LIKE N'%Платформа Microsoft .NET и язык программирования C#');
--DECLARE @number_of_lessons	AS	TINYINT	=(SELECT number_of_lessons	FROM Disciplines	WHERE discipline_name LIKE N'%Платформа Microsoft .NET и язык программирования C#');
--DECLARE @discipline			AS	SMALLINT=(SELECT discipline_id		FROM Disciplines	WHERE discipline_name LIKE N'%Основы разработки приложений с использованием Windows Forms и WPF');
--DECLARE @number_of_lessons	AS	TINYINT	=(SELECT number_of_lessons	FROM Disciplines	WHERE discipline_name LIKE N'%Основы разработки приложений с использованием Windows Forms и WPF');
--DECLARE @discipline			AS	SMALLINT=(SELECT discipline_id		FROM Disciplines	WHERE discipline_name LIKE N'%Теория баз данных. Программирование MS SQL Server');
--DECLARE @number_of_lessons	AS	TINYINT	=(SELECT number_of_lessons	FROM Disciplines	WHERE discipline_name LIKE N'%Теория баз данных. Программирование MS SQL Server');
--DECLARE @discipline			AS	SMALLINT=(SELECT discipline_id		FROM Disciplines	WHERE discipline_name LIKE N'%ADO.NET');
--DECLARE @number_of_lessons	AS	TINYINT	=(SELECT number_of_lessons	FROM Disciplines	WHERE discipline_name LIKE N'%ADO.NET');
--DECLARE @discipline			AS	SMALLINT=(SELECT discipline_id		FROM Disciplines	WHERE discipline_name LIKE N'Системное%');
--DECLARE @number_of_lessons	AS	TINYINT	=(SELECT number_of_lessons	FROM Disciplines	WHERE discipline_name LIKE N'Системное%');
DECLARE @discipline			AS	SMALLINT=(SELECT discipline_id		FROM Disciplines	WHERE discipline_name LIKE N'Сетевое%');
DECLARE @number_of_lessons	AS	TINYINT	=(SELECT number_of_lessons	FROM Disciplines	WHERE discipline_name LIKE N'Сетевое%');
DECLARE @lesson_number		AS	TINYINT	=0;	--Номер занятия
--DECLARE @teacher			AS	SMALLINT=(SELECT teacher_id			FROM Teachers		WHERE last_name=N'Свищев');
--DECLARE @teacher			AS	SMALLINT=(SELECT teacher_id			FROM Teachers		WHERE last_name=N'Мясников');
--DECLARE @teacher			AS	SMALLINT=(SELECT teacher_id			FROM Teachers		WHERE last_name=N'Нуптуллин');
DECLARE @teacher			AS	SMALLINT=(SELECT teacher_id			FROM Teachers		WHERE first_name=N'Олег');
--DECLARE @start_date			AS	DATE	=N'2025-02-11';
--DECLARE @start_date			AS	DATE	=N'2025-02-13';
--DECLARE @start_date			AS	DATE	=N'2025-04-08';
--DECLARE @start_date			AS	DATE	=N'2025-07-29';
--DECLARE @start_date			AS	DATE	=N'2025-10-16';
--DECLARE @start_date			AS	DATE	=N'2025-11-08';
--DECLARE @start_date			AS	DATE	=N'2025-12-18';
--DECLARE @start_date			AS	DATE	=N'2026-02-03';
--DECLARE @start_date			AS	DATE	=N'2026-03-03';
--DECLARE @start_date			AS	DATE	=N'2026-03-31';
DECLARE @start_date			AS	DATE	=N'2026-04-28';
DECLARE @start_time			AS	TIME(0)	=N'18:30';
DECLARE @date				AS	DATE	=@start_date;
DECLARE @time				AS	TIME(0)	=@start_time;

PRINT @group;
PRINT @discipline;
PRINT @number_of_lessons;
PRINT @teacher;
PRINT @start_date;
PRINT @start_time;
PRINT N'===============================================================';

WHILE @lesson_number < @number_of_lessons
BEGIN
	SET @time = @start_time;
	PRINT FORMATMESSAGE(N'%i, %s %s %s', @lesson_number, CAST(@date AS NVARCHAR(12)), DATENAME(WEEKDAY, @date), CAST(@time AS NVARCHAR(12)));
	--IF NOT EXISTS (SELECT lesson_id FROM Schedule WHERE [date]=@date AND [time]=@time)
	--	INSERT Schedule
	--				([group],	discipline,	teacher,	[date], [time], spent)
	--	VALUES		(@group,	@discipline,@teacher,	@date,	@time,	IIF(@date<GETDATE(), 1, 0));
	--SET @time = DATEADD(MINUTE, 95, @time);
	--SET @lesson_number += 1;
	EXEC sp_InsertLesson @group, @discipline, @teacher, @date, @time OUTPUT, @lesson_number OUTPUT;

	PRINT FORMATMESSAGE(N'%i, %s %s %s', @lesson_number, CAST(@date AS NVARCHAR(12)), DATENAME(WEEKDAY, @date), CAST(@time AS NVARCHAR(12)));
	--IF NOT EXISTS (SELECT lesson_id FROM Schedule WHERE [date]=@date AND [time]=@time)
	--	INSERT Schedule
	--				([group],	discipline,	teacher,	[date], [time], spent)
	--	VALUES		(@group,	@discipline,@teacher,	@date,	@time,	IIF(@date<GETDATE(), 1, 0));
	--SET @lesson_number += 1;
	EXEC sp_InsertLesson @group, @discipline, @teacher, @date, @time OUTPUT, @lesson_number OUTPUT;

	SET @date = DATEADD(DAY, IIF(DATEPART(WEEKDAY, @date)=6, 3 , 2), @date);
	--						DATEPART(WEEKDAY, @date) == 6  ? 3 : 2
END

--	CAST(value AS TYPE);	Явное преобразование значения (value) в желаемый тип (TYPE);	(type)value;
--	DATENAME(PART, date);	Возвращает название фрагмента даты (месяца, дня недели);
--	DATEPART(PART, date);	Возвращает числовое значение фрагмента даты (месяца, дня недели);
--	DATEADD(UNIT, amount, date OR time); Добавляет заданное количество (amount) единиц времени (UNIT) к дате либо времени (date OR time);
--	IIF(CONDITION, value_1, value_2); Conditional Ternary Operator: 
--	Если условие (CONDITION) вернуло TRUE, то IIF возращает значение 'value_1',в противном случае - 'value_2';


SELECT 
		[Группа]		=	group_name,
		[Дисциплина]	=	discipline_name,
		[Преподаватель]	=	FORMATMESSAGE(N'%s %s %s', last_name, first_name, middle_name),
		[Дата]			=	[date],
		[День недели]	=	DATENAME(WEEKDAY, [date]),
		[Время]			=	[time],
		[Статус]		=	IIF(spent=1, N'Проведено', N'Запланировано')
FROM	Schedule,Groups,Teachers,Disciplines
WHERE	[group]			=	group_id
AND		discipline		=	discipline_id
AND		teacher			=	teacher_id
;