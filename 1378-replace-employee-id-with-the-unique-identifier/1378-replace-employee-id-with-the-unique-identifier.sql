SELECT u.unique_id, e.name
FROM Employees AS e
LEFT JOIN EmployeeUNI AS u
    ON e.id = u.id;

/*
跨表找对应关系要用 JOIN ... ON

INNER JOIN
(直接写 JOIN 默认就是它)	只保留两张表都能匹配上的数据,对不上的直接扔掉

LEFT JOIN
(左连接)	保留左边表的所有数据，右边表匹配不上就填 NULL
    ON 意思是找右表能和左表对上的数据,然后将多表数据合并成一个临时的宽表,以供下一步(比如SELECT)输出需要的列

SELECT u.unique_id, e.name 的顺序，直接决定输出表格从左到右是哪几列。题目要求表头是 unique_id | name，就按这个顺序写。
*/
