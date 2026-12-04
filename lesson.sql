/*
Example lesson stub
*/
SELECT	PS.PatientId,
		PS.Hospital,
		PS.Ward,
		PS.AdmittedDate,
		PS.DischargeDate,
		DATEDIFF(day, PS.AdmittedDate, PS.DischargeDate) AS LengthOfStay
FROM	PatientStay PS
where PS.Hospital IN ('Kingston', 'PRUH')
and ps.AdmittedDate between '2024-02-27' and '2024-03-01'
--and ps.Ward in ('Day Surgery', 'General Surgery')
--and  ps.ward like '% surgery'
ORDER BY 
ps.AdmittedDate ASC, ps.PatientId desc;


SELECT	Hospital,
		COUNT(DISTINCT PatientId) AS NumberOfPatients,
		SUM(Tariff) AS TotalTariff
FROM	PatientStay
GROUP BY Hospital
ORDER BY Hospital;



