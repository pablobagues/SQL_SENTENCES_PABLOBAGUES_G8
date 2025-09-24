USE employee_reward;
-- 1
SELECT * FROM employee;
-- 2
SELECT First_name from employee;
SELECT Last_name from employee;
-- 3
SELECT First_name AS Nombre_del_empleado FROM employee;
-- 4 
SELECT LOWER(Last_name) FROM employee;
-- 5 
SELECT UPPER(Last_name) FROM employee;
-- 6
SELECT DISTINCT Department FROM employee;
-- 7
SELECT substring(First_name, 1, 4) FROM employee;
-- 8
SELECT First_name,
	instr(First_name, "h") AS position_h
    FROM employee
    WHERE First_name = "John";
-- 9
SELECT LTRIM(First_name) FROM employee;
-- 10 
SELECT RTRIM(First_name) FROM employee;
-- 11
SELECT COUNT(First_name) FROM employee 
WHERE First_nAme LIKE "%a%" AND Last_name NOT LIKE "%a%";
-- 12
SELECT e.First_name, e.Department
FROM employee e
JOIN reward r ON e.Employee_id = r.Employee_ref_id
WHERE r.date_reward < "2019-04-01";
-- 13
SELECT Department, FLOOR(AVG(Salary)) AS salario_promedio FROM employee
GROUP BY Department
ORDER BY salario_promedio DESC;
 
 
 -- Obtenga todos los empleados.
-- Mostrar el nombre y apellido de todos los empleados.
-- Muestra todos los valores de la columna “Nombre” usando el alias “Nombre del empleado”
-- Obtener todos los “Apellido” en minúsculas.Obtener todos los “Apellido” en mayúsculas.
-- Obtenga un “DEPARTAMENTO” único.
-- Obtenga los primeros 4 caracteres de la columna “FIRST_NAME”.
-- Obtenga la posición de la letra “h” en “John”.
-- Obtenga todos los valores de la columna “FIRST_NAME” después de eliminar el espacio en blanco a la derecha.
-- Obtenga todos los valores de la columna “FIRST_NAME” después de eliminar el espacio en blanco de la izquierda.
-- ¿Cuántos clientes tienen la letra “a” en su nombre y su apellido no?
-- Empleados cuya fecha de recompensa es anterior a abril de 2019. Se devuelve una tabla con el nombre y el departamento.
-- Devuelve en orden descendente el salario promedio por departamento, sin decimales.