create database btthss10;
use btthss1;

create table Patients(
	Patient_ID varchar(5) primary key,
    Full_Name varchar(100) not null,
    Admission_Time datetime default(current_timestamp() )
);

create table Vitals_Logs(
	Log_ID int auto_increment primary key,
    Patient_ID varchar(5),
    foreign key (Patient_ID) references Patients(Patient_ID),
    Heart_Rate int check(Heart_Rate>0),
    Blood_Pressure varchar(20),
    Record_Time datetime
);

create index idx_Patient_ID_Record_Time on Vitals_Logs(Patient_ID, Record_Time);

create view ER_Dashboard_View as
select p.Patient_ID,
p.Full_Name,
ifnull(v.Heart_Rate, 'Pending') as Heart_Rate,
case
when v.Heart_Rate > 120 or v.Heart_Rate < 50 then 'CRITICAL'
else 'STABLE'
end as Urgency_Level
from Patients p
left join Vitals_Logs v
on p.Patient_ID = v.Patient_ID
and v.Record_Time = (
select max(v2.Record_Time)
from Vitals_Logs v2
where v2.Patient_ID = p.Patient_ID
);

select * from ER_Dashboard_View;

update ER_Dashboard_View
set Heart_Rate = 80
where Patient_ID = 'BN001';