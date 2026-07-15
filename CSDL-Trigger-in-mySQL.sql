CREATE DATABASE company;

USE company;

CREATE TABLE employee(
	id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    department VARCHAR(50) NOT NULL,
	salary DECIMAL (10,2)
);

ALTER TABLE employee
RENAME TO employees;


DELIMITER $$

CREATE TRIGGER update_department 
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN 
	IF NEW.salary >= 5000 THEN 
		SET new.department = 'Management';
	ELSEIF NEW.salary >=3000 THEN 
		SET new.department = 'Sales';
	ELSE
		SET new.department = 'Support';
	END IF;
END$$

DELIMITER ;

INSERT INTO employees (name, department, salary)
VALUE ("James","",3600),
	("Smith","",2000),
	("Kenny","",6000);

