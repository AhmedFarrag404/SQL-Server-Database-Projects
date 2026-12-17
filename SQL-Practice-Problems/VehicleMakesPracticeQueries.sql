select * from VehicleMasterDetails


--Problem 2: Get all vehicles made between 1950 and 2000
select * from VehicleDetails
where Year between 1950 and 2000
order by Year asc


--Problem 3 : Get number vehicles made between 1950 and 2000
select count (*) as NumberOfVehicles from VehicleDetails
where Year between 1950 and 2000


--Problem 4 : Get number vehicles made between 1950 and 2000 per make and order them by Number Of Vehicles Descending
SELECT Makes.Make, count (*) as NumberOfVehicles
FROM     VehicleDetails INNER JOIN
                  Makes ON VehicleDetails.MakeID = Makes.MakeID
where Year between 1950 and 2000
group by Makes.Make
order by  NumberOfVehicles desc;


--Problem 5 : Get All Makes that have manufactured more than 12000 Vehicles in years 1950 to 2000
SELECT Makes.Make, count (*) as NumberOfVehicles
FROM     VehicleDetails INNER JOIN
                  Makes ON VehicleDetails.MakeID = Makes.MakeID
where Year between 1950 and 2000
group by Makes.Make
having COUNT(*) > 12000
order by  NumberOfVehicles desc


--Problem 5 : Get All Makes that have manufactured more than 12000 Vehicles in years 1950 to 2000
select * from
(
    SELECT Makes.Make, count (*) as NumberOfVehicles
    FROM     VehicleDetails INNER JOIN
                      Makes ON VehicleDetails.MakeID = Makes.MakeID
    where Year between 1950 and 2000
    group by Makes.Make
)R1
where NumberOfVehicles > 12000
order by  NumberOfVehicles desc




--Problem 6: Get number of vehicles made between 1950 and 2000 per make and add total vehicles column beside
SELECT Makes.Make, count (*) as NumberOfVehicles,(select count (*)  from VehicleDetails) as TotalVehicles
FROM     VehicleDetails INNER JOIN
                  Makes ON VehicleDetails.MakeID = Makes.MakeID
where Year between 1950 and 2000
group by Makes.Make
order by  NumberOfVehicles desc;




--Problem 7: Get number of vehicles made between 1950 and 2000 per make and add total vehicles column beside it, then calculate it's percentage
select * , CAST(NumberOfVehicles as float) /  CAST(TotalVehicles as float) * 100 as Perc from
(
    SELECT Makes.Make, count (*) as NumberOfVehicles,(select count (*)  from VehicleDetails) as TotalVehicles
    FROM     VehicleDetails INNER JOIN
                      Makes ON VehicleDetails.MakeID = Makes.MakeID
    where Year between 1950 and 2000
    group by Makes.Make
)R1
order by  NumberOfVehicles desc;




--Problem 8: Get Make, FuelTypeName and Number of Vehicles per FuelType per Make
SELECT Makes.Make, FuelTypes.FuelTypeName,COUNT (*) as NumberOfVehicles
FROM     FuelTypes INNER JOIN
                  VehicleDetails ON FuelTypes.FuelTypeID = VehicleDetails.FuelTypeID INNER JOIN
                  Makes ON VehicleDetails.MakeID = Makes.MakeID
group by Makes.Make,FuelTypes.FuelTypeName
order by Makes.Make asc



--Problem 9: Get all vehicles that runs with GAS
SELECT VehicleDetails.*, FuelTypes.FuelTypeName
FROM     VehicleDetails INNER JOIN
                  FuelTypes ON VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID
where FuelTypes.FuelTypeName = N'Gas'



--Problem 10: Get all Makes that runs with GAS
SELECT distinct Makes.Make, FuelTypes.FuelTypeName
FROM     VehicleDetails INNER JOIN
                  FuelTypes ON VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID INNER JOIN
                  Makes ON VehicleDetails.MakeID = Makes.MakeID
where FuelTypes.FuelTypeName = N'Gas'


--Problem 11: Get Total Makes that runs with GAS
select count (*) as TotalMakesRunsOnGas 
from (
    SELECT distinct Makes.Make, FuelTypes.FuelTypeName
    FROM     VehicleDetails INNER JOIN
                      FuelTypes ON VehicleDetails.FuelTypeID = FuelTypes.FuelTypeID INNER JOIN
                      Makes ON VehicleDetails.MakeID = Makes.MakeID
    where FuelTypes.FuelTypeName = N'Gas'
)R1



--Problem 12: Count Vehicles by make and order them by NumberOfVehicles from high to low.

SELECT Makes.Make, count (*) as NumberOfVehicles
FROM     VehicleDetails INNER JOIN
                  Makes ON VehicleDetails.MakeID = Makes.MakeID
group by Makes.Make
order by  NumberOfVehicles desc;




--Problem 13: Get all Makes/Count Of Vehicles that manufactures more than 20K Vehicles
SELECT Makes.Make, count (*) as NumberOfVehicles
FROM     VehicleDetails INNER JOIN
                  Makes ON VehicleDetails.MakeID = Makes.MakeID
group by Makes.Make
having COUNT(*) > 20000
order by  NumberOfVehicles desc



--Problem 14: Get all Makes with make starts with 'B'
select Makes.Make from Makes
where Makes.Make like 'B%'


--Problem 15: Get all Makes with make ends with 'W'
select Makes.Make from Makes
where Makes.Make like '%W'


--Problem 16: Get all Makes that manufactures DriveTypeName = FWD
SELECT distinct Makes.Make, DriveTypes.DriveTypeName
FROM     DriveTypes INNER JOIN
                  VehicleDetails ON DriveTypes.DriveTypeID = VehicleDetails.DriveTypeID INNER JOIN
                  Makes ON VehicleDetails.MakeID = Makes.MakeID
where DriveTypes.DriveTypeName = 'FWD'


--Problem 17: Get total Makes that Mantufactures DriveTypeName=FWD
select count (*) MakeWithFWD
from(
    SELECT distinct Makes.Make, DriveTypes.DriveTypeName
    FROM     DriveTypes INNER JOIN
                      VehicleDetails ON DriveTypes.DriveTypeID = VehicleDetails.DriveTypeID INNER JOIN
                      Makes ON VehicleDetails.MakeID = Makes.MakeID
    where DriveTypes.DriveTypeName = 'FWD'
)R1


--Problem 18: Get total vehicles per DriveTypeName Per Make and order them per make asc then per total Desc
SELECT distinct Makes.Make, DriveTypes.DriveTypeName,count (*) as Total
FROM     DriveTypes INNER JOIN
                    VehicleDetails ON DriveTypes.DriveTypeID = VehicleDetails.DriveTypeID INNER JOIN
                    Makes ON VehicleDetails.MakeID = Makes.MakeID
group by Makes.Make, DriveTypes.DriveTypeName
order by Make asc,Total desc



--Problem 19: Get total vehicles per DriveTypeName Per Make then filter only results with total > 10,000
SELECT distinct Makes.Make, DriveTypes.DriveTypeName,count (*) as Total
FROM     DriveTypes INNER JOIN
                    VehicleDetails ON DriveTypes.DriveTypeID = VehicleDetails.DriveTypeID INNER JOIN
                    Makes ON VehicleDetails.MakeID = Makes.MakeID
group by Makes.Make, DriveTypes.DriveTypeName
having count(*) >10000
order by Make asc,Total desc



--Problem 20: Get all Vehicles that number of doors is not specified
select * from VehicleDetails 
where NumDoors is null


--Problem 21: Get Total Vehicles that number of doors is not specified
select count(*) TotalWithNoSpecifiedDoors from VehicleDetails 
where NumDoors is null


--Problem 22: Get percentage of vehicles that has no doors specified
select 
        (
            CAST(  (select count(*) TotalWithNoSpecifiedDoors from VehicleDetails where NumDoors is null) as float)
            /
            CAST(  (select count(*) from VehicleDetails as TotalVehicles) as float)
        )as PercOfNoSpecifiedDoors;



--Problem 23: Get MakeID , Make, SubModelName for all vehicles that have SubModelName 'Elite'
SELECT    distinct    VehicleDetails.MakeID, Makes.Make, SubModelName
FROM            VehicleDetails INNER JOIN
                         SubModels ON VehicleDetails.SubModelID = SubModels.SubModelID INNER JOIN
                         Makes ON VehicleDetails.MakeID = Makes.MakeID
	
	where SubModelName='Elite'



--Problem 24: Get all vehicles that have Engines > 3 Liters and have only 2 doors
Select  * from VehicleDetails 
where Engine_Liter_Display > 3 and NumDoors = 2;




--Problem 25: Get make and vehicles that the engine contains 'OHV' and have Cylinders = 4
SELECT         Makes.Make, VehicleDetails.*
FROM            VehicleDetails INNER JOIN
                         Makes ON VehicleDetails.MakeID = Makes.MakeID
WHERE        (VehicleDetails.Engine LIKE '%OHV%') AND (VehicleDetails.Engine_Cylinders = 4)



--Problem 26: Get all vehicles that their body is 'Sport Utility' and Year > 2020
SELECT Bodies.BodyName, VehicleDetails.*
FROM     VehicleDetails INNER JOIN
                  Bodies ON VehicleDetails.BodyID = Bodies.BodyID
where VehicleDetails.Year > 2020 and Bodies.BodyName = 'Sport Utility'



--Problem 27: Get all vehicles that their Body is 'Coupe' or 'Hatchback' or 'Sedan'
SELECT Bodies.BodyName, VehicleDetails.*
FROM     VehicleDetails INNER JOIN
                  Bodies ON VehicleDetails.BodyID = Bodies.BodyID
where BodyName in ('Coupe' , 'Hatchback' ,'Sedan')



-- Problem 28: Get all vehicles that their body is 'Coupe' or 'Hatchback' or 'Sedan' and manufactured in year 2008 or 2020 or 2021
SELECT Bodies.BodyName, VehicleDetails.*
FROM     VehicleDetails INNER JOIN
                  Bodies ON VehicleDetails.BodyID = Bodies.BodyID
where BodyName in ('Coupe' , 'Hatchback' ,'Sedan') and Year in (2008,2020,2021)




--Problem 29: Return found=1 if there is any vehicle made in year 1950
select Found = 1
where 
exists (
        select top 1 * from VehicleDetails where Year =1950
        )


--Problem 30: Get all Vehicle_Display_Name, NumDoors and add extra column to describe number of doors by words, and if door is null display 'Not Set'
select Vehicle_Display_Name,NumDoors,
CASE
    when NumDoors = 0 Then 'Zero Doors'
    when NumDoors = 2 Then 'Two Doors'
    when NumDoors = 3 Then 'Three Doors'
    when NumDoors = 4 Then 'Four Doors'
    when NumDoors = 5 Then 'Five Doors'
    when NumDoors = 6 Then 'Six Doors'
    when NumDoors = 8 Then 'Zero Doors'
    when NumDoors is null Then 'Not Set'
    ELSE 'UNKNOWN'
END as DoorDescription 
from VehicleDetails



--Problem 31: Get all Vehicle_Display_Name, year and add extra column to calculate the age of the car then sort the results by age desc
select Vehicle_Display_Name,Year,Age = Year(GETDATE()) - Year
from VehicleDetails 
order by Age desc




--Problem 32: Get all Vehicle_Display_Name, year, Age for vehicles that their age between 15 and 25 years old
select * from 
(select Vehicle_Display_Name,Year,Age = Year(GETDATE()) - Year
from VehicleDetails) R1
where Age between 15 and 25




--Problem 33: Get Minimum Engine CC , Maximum Engine CC , and Average Engine CC of all Vehicles
select MIN(Engine_CC) as MinimumEngineCC, Max(Engine_CC) as MaximumEngineCC,AVG(Engine_CC) as AverageEngineCC from VehicleDetails




--Problem 34: Get all vehicles that have the minimum Engine_CC
Select VehicleDetails.Vehicle_Display_Name from VehicleDetails
where Engine_CC = ( select  Min(Engine_CC) as MinEngineCC  from VehicleDetails )



--Problem 35: Get all vehicles that have the Maximum Engine_CC
Select VehicleDetails.Vehicle_Display_Name from VehicleDetails
where Engine_CC = ( select  Max(Engine_CC) as MaxEngineCC  from VehicleDetails )


-- Problem 36: Get all vehicles that have Engin_CC below average
Select VehicleDetails.Vehicle_Display_Name from VehicleDetails
where Engine_CC < ( select Avg (Engine_CC) as AverageEngineCC  from VehicleDetails )



--Problem 37: Get total vehicles that have Engin_CC above average
select Count(*) as NumberOfVehiclesAboveAverageEngineCC from
(
 
	Select ID,VehicleDetails.Vehicle_Display_Name from VehicleDetails
	where Engine_CC > ( select  Avg(Engine_CC) as MinEngineCC  from VehicleDetails )

) R1



--Problem 38: Get all unique Engin_CC and sort them Desc
Select  distinct  Engine_CC from VehicleDetails
Order By Engine_CC Desc



--Get the maximum 3 Engine CC
select distinct  top 3 Engine_CC from VehicleDetails
Order By Engine_CC Desc



--Problem 40: Get all vehicles that has one of the Max 3 Engine CC
Select Vehicle_Display_Name from VehicleDetails
where Engine_CC in
(
    select distinct  top 3 Engine_CC from VehicleDetails
    Order By Engine_CC Desc
)



--Problem 41: Get all Makes that manufactures one of the Max 3 Engine CC
SELECT        distinct Makes.Make
FROM            VehicleDetails INNER JOIN
                         Makes ON VehicleDetails.MakeID = Makes.MakeID
WHERE        (VehicleDetails.Engine_CC IN
                             (SELECT DISTINCT TOP (3) Engine_CC
                               FROM            VehicleDetails 
                               ORDER BY Engine_CC DESC)
							 )
Order By Make



--Problem 42: Get a table of unique Engine_CC and calculate tax per Engine CC
select Engine_CC,

	CASE
		WHEN Engine_CC between 0 and 1000 THEN 100
		 WHEN Engine_CC between 1001 and 2000 THEN 200
		 WHEN Engine_CC between 2001 and 4000 THEN 300
		 WHEN Engine_CC between 4001 and 6000 THEN 400
		 WHEN Engine_CC between 6001 and 8000 THEN 500
		 WHEN Engine_CC > 8000 THEN 600	
		ELSE 0

	END as Tax

from 
(
	select distinct Engine_CC from VehicleDetails
	
) R1
order by Engine_CC



--Problem 43: Get Make and Total Number Of Doors Manufactured Per Make
SELECT Makes.Make,SUM( VehicleDetails.NumDoors) as TotalNumberOfDoors
FROM     VehicleDetails INNER JOIN
                  Makes ON VehicleDetails.MakeID = Makes.MakeID
group by Makes.Make
Order By TotalNumberOfDoors desc



--Problem 44: Get Total Number Of Doors Manufactured by 'Ford'
SELECT Makes.Make,SUM( VehicleDetails.NumDoors) as TotalNumberOfDoors
FROM     VehicleDetails INNER JOIN
                  Makes ON VehicleDetails.MakeID = Makes.MakeID
group by Makes.Make
having Makes.Make = 'Ford'



--Problem 45: Get Number of Models Per Make
SELECT Makes.Make,COUNT(*) as  NumberOfModels
FROM     Makes INNER JOIN
                  MakeModels ON Makes.MakeID = MakeModels.MakeID
GROUP BY Makes.Make
Order By NumberOfModels Desc


--Problem 46: Get the highest 3 manufacturers that make the highest number of models
SELECT top 3 Makes.Make,COUNT(*) as  NumberOfModels
FROM     Makes INNER JOIN
                  MakeModels ON Makes.MakeID = MakeModels.MakeID
GROUP BY Makes.Make
Order By NumberOfModels Desc



--  Problem 47: Get the highest number of models manufactured
select Max(NumberOfModels) as MaxNumberOfModels
from
(

		SELECT        Makes.Make, COUNT(*) AS NumberOfModels
		FROM            Makes INNER JOIN
								 MakeModels ON Makes.MakeID = MakeModels.MakeID
		GROUP BY Makes.Make
		
) R1



--Problem 48: Get the highest Manufacturers manufactured the highest number of models
SELECT        Makes.Make, COUNT(*) AS NumberOfModels
		FROM            Makes INNER JOIN
								 MakeModels ON Makes.MakeID = MakeModels.MakeID
		GROUP BY Makes.Make

		having COUNT(*) = (

										select Max(NumberOfModels) as MaxNumberOfModels
										from
										(

												SELECT      MakeID, COUNT(*) AS NumberOfModels
												FROM       
																		 MakeModels
												GROUP BY MakeID
												
										) R1

							)




--Problem 48: Problem 49: Get the Lowest Manufacturers manufactured the lowest number of models
SELECT        Makes.Make, COUNT(*) AS NumberOfModels
		FROM            Makes INNER JOIN
								 MakeModels ON Makes.MakeID = MakeModels.MakeID
		GROUP BY Makes.Make

		having COUNT(*) = (

										select MIN(NumberOfModels) as MaxNumberOfModels
										from
										(

												SELECT      MakeID, COUNT(*) AS NumberOfModels
												FROM       
																		 MakeModels
												GROUP BY MakeID
												
										) R1

							)





--Problem 50: Get all Fuel Types , each time the result should be showed in random order 
select * from FuelTypes
order by NEWID()