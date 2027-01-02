select n.student_id,n.student_name,s.subject_name,
count(e.subject_name) as attended_exams
from Students as n
cross join Subjects as s
left join Examinations as e
on n.student_id = e.student_id
and s.subject_name = e.subject_name
group by
n.student_id,
n.student_name,
s.subject_name
order by n.student_id,s.subject_name;