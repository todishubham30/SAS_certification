/*	Assignment No. 2		     % contribution    Which question solved?
	Name	_Cyrus Chinoy_____________100%________ _____ Ques7,8,9,10___
	Name	_Evan Shibata_____________100%________ _____ Ques7,8,9,10___
	Name	_Noe Gabison _____________100%________ _____ Ques7,8,9,10___
	Name	_Shubham Todi_____________100%________ _____ Ques7,8,9,10___
	
	Mark	 			_____14_____/______14_____
*/ 

*below libname statement creates all source sas datasets in a particular library;
libname data445 'C:\445\Course_data'; *library is defined and named(data445) start of code to create datasets in SAS from local computer folder "C:\445\Course_data" where all course datsets are stored;

*below codes are predefined formats which will be used later to make results visually appealing;
options fmtsearch=(data445);
Options fullstimer SYMBOLGEN MPRINT;

*Question 7.2, 7.6;
*7.2 Using the SAS data set Hosp, use PROC PRINT to list observations for Subject values of 5, 100, 150, and 200. Do this twice, once using OR operators and once using the IN operator.
Note: Subject is a numeric variable.;
*using multiple OR statements;
proc print data=data445.hosp; *basic proc print statement to print data from library "data445" and dataset "hosp";
	where Subject = 5 OR Subject = 100 OR Subject = 150 OR Subject = 200; *"or" statements are used with "where" statement to print filtered table with variable values in given list;
	title "Method 1: Using OR Operators";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Method 1: Using OR Operators					
					
Obs	AdmitDate	quarter	DOB	DischrDate	Subject
5	08/03/2003	6	06/28/1928	08/12/2003	5
100	11/05/2004	11	09/10/1980	11/15/2004	100
150	03/31/2005	12	02/07/1923	04/11/2005	150
200	07/02/2004	10	09/25/1931	07/10/2004	200
*/
*using in statement;
proc print data=data445.hosp; *basic proc print statement to print data from library "data445" and dataset "hosp";
	where Subject in (5, 100, 150, 200); *"in" statement is used with "where" statement to print filtered table with variable values in given list;
	title "Method 2: Using IN Operator";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Method 2: Using IN Operator					
					
Obs	AdmitDate	quarter	DOB	DischrDate	Subject
5	08/03/2003	6	06/28/1928	08/12/2003	5
100	11/05/2004	11	09/10/1980	11/15/2004	100
150	03/31/2005	12	02/07/1923	04/11/2005	150
200	07/02/2004	10	09/25/1931	07/10/2004	200
*/
*7.6 Using the Sales data set, list all the observations where Region is North and Quantity is less than 60. Include in this list any observations where the customer name (Customer) is Pet's are Us.;
data filtered_sales; *Creates a new dataset in "Work" library called "filtered_sales";
    set data445.sales; *Reads the original "sales" dataset from "data445" library;
    if (Region = 'North' and Quantity < 60) or (Customer = "Pet's are Us"); *The condition to filters the rows for new table using if and or statements based on asked question;
run;
*Print the filtered_sales dataset, showing the filtered records;
proc print data=filtered_sales; *no library means refer to "Work" library in which previous step dataset was saved;
	title "Observations: North Region with Quantity < 60 OR Customer contains Pet's are Us";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Observations: North Region with Quantity < 60 OR Customer contains Pet's are Us								
								
Obs	EmpID	Name	Region	Customer	Item	Quantity	UnitCost	TotalSales
1	1843	George Smith	North	Minimart Inc.	188S	3	5199	15597
2	1843	George Smith	North	Minimart Inc.	188S	3	5199	15597
3	1843	George Smith	North	Barco Corporation	908X	1	5129	5129
4	9888	Sharon Lu	West	Pet's are Us	100W	1000	1.99	1990
5	1843	George Smith	North	Barco Corporation	144L	50	8.99	449.5
6	177	Glenda Johnson	North	Minimart Inc.	777	5	10.5	52.5
*/

/*Question 8.4, 8.10, 8.14 (plot the quadratic function using the code below)
proc gplot data=square;
plot y*n;
run;
*/
*8.4 Count the number of missing values for the variables A, B, and C in the Missing data set. Add the cumulative number of missing values to each observation (use variable names MissA, MissB, and MissC). Use the MISSING function to test for the missing values;
*counting number of missing values using simple if statements;
/* Step 1: Create a new dataset with missing value indicators */
data Missing_Counts;
    set data445.missing;

    /* Step 2: Use MISSING() function to identify missing values */
    if missing(A) then MissA = 1; else MissA = 0;
    if missing(B) then MissB = 1; else MissB = 0;
    if missing(C) then MissC = 1; else MissC = 0;
run;

/* Step 3: Calculate cumulative counts of missing values */
data Missing_Final;
    set Missing_Counts;
    retain CumMissA CumMissB CumMissC 0; /* retain cumulative totals */

    CumMissA + MissA;
    CumMissB + MissB;
    CumMissC + MissC;
run;

*Step 4: Display results;
proc print data=Missing_Final noobs;
    var A B C MissA MissB MissC CumMissA CumMissB CumMissC;
    title "Cumulative Missing Value Counts for A, B, and C";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Cumulative Missing Value Counts for A, B, and C								
								
A	B	C	MissA	MissB	MissC	CumMissA	CumMissB	CumMissC
X	Y	Z	0	0	0	0	0	0
X	Y	Y	0	0	0	0	0	0
Z	Z	Z	0	0	0	0	0	0
X	X		0	0	1	0	0	1
Y	Z		0	0	1	0	0	2
X			0	1	1	0	1	3
*/
*8.10 You are testing three speed-reading methods (A, B, and C) by randomly assigning 10 subjects to each of the three methods. You are given the results as three lines of reading speeds, each line presenting the results from each of the three methods, respectively. Here are the results
250 255 256 300 244 268 301 322 256 333
267 275 256 320 250 340 345 290 280 350
350 350 340 290 377 401 380 310 299 399
Create a temporary SAS data set from these three lines of data. Each observation should contain Method (A, B, or C), and Score. There should be 30 observations in this data set. Use a DO loop to create the Method variable and remember to use a single trailing @ in your INPUT statement. Provide a listing of this data set using PROC PRINT;
data speed_reading_methods;
    input @;                                    *holds the current line for reading before entering the DO loop;
    do i = 1 to 10;                             *loops through each score in the current line (1-10);
        if _N_ = 1 then Method = 'A';           *refers to the line number currently being read (1 for A, 2 for B, 3 for C);
        else if _N_ = 2 then Method = 'B';
        else if _N_ = 3 then Method = 'C';

        input Score @;                          *reads the next number from the line and holds the line for the next iteration;
        output;                                 *writes one observation per score;
    end;
    drop i;                                     *Removes the loop index from the final dataset;
*Contains the actual data 3 lines, each with 10 scores;
datalines;
250 255 256 300 244 268 301 322 256 333
267 275 256 320 250 340 345 290 280 350
350 350 340 290 377 401 380 310 299 399
;
run;
*printing (listing) of 30 rows of dataset stored in "reading_speeds";
proc print data=speed_reading_methods;
	title "Speed-Reading Methods Study Results";
    title2 "30 Observations: 10 Subjects per Method (A, B, C)";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Speed-Reading Methods Study Results		
		
30 Observations: 10 Subjects per Method (A, B, C)		
		
Obs	Method	Score
1	A	250
2	A	255
3	A	256
4	A	300
5	A	244
6	A	268
7	A	301
8	A	322
9	A	256
10	A	333
11	B	267
12	B	275
13	B	256
14	B	320
15	B	250
16	B	340
17	B	345
18	B	290
19	B	280
20	B	350
21	C	350
22	C	350
23	C	340
24	C	290
25	C	377
26	C	401
27	C	380
28	C	310
29	C	299
30	C	399
*/
*We could use (obs = 10) statement with proc print as it has large number of rows and will look good to do that here;
*ex code;
proc print data=speed_reading_methods (obs=10);
	title "Speed-Reading Methods Study Results";
    title2 "Top 10 Observations";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Speed-Reading Methods Study Results		
		
Top 10 Observations		
		
Obs	Method	Score
1	A	250
2	A	255
3	A	256
4	A	300
5	A	244
6	A	268
7	A	301
8	A	322
9	A	256
10	A	333
Although I dont use it to in original code to show and tell our complete table/dataset generated correctly with no mistakes*/
/*8.14 Generate a table of integers and squares starting at 1 and ending when the square value is greater than 100. Use either a DO UNTIL or DO WHILE statement to accomplish this.(plot the quadratic function using the code below)
proc gplot data=square;
plot y*n;
run;
*/
data square;
    /* Initialize variables */
    n = 0;
    /* Start the DO UNTIL loop */
    do until (n**2 > 100); *loop will keep running until "n**2 > 100" or "the square of the number(n) is greater than 100";
		n + 1; /* Increment num by 1 for next iteration*/
        y = n**2;                   *For each iteration, the square of num(n) = x**2 (square of n) is calculated and stored in the "y" variable;
	output;                     *value number'n' and its square value'y' stored in pairs in dataset "square";
    end;                               *ends current loop takes back to do until loop statement check;
run;
/*proc print statement is used to display the result */
proc print data=square;
	title "Table of Integers and Squares (Until Square > 100 == sq. of 11 last value)";
run;
/*results
Table of Integers and Squares (Until Square > 100 == sq. of 11 last value)		
		
Obs	n	y
1	1	1
2	2	4
3	3	9
4	4	16
5	5	25
6	6	36
7	7	49
8	8	64
9	9	81
10	10	100
11	11	121
*/
*plotting the quadratic function using the given code;
proc gplot data=square;
	plot y*n;
	symbol v=dot i=join c=blue;
    title "Plot of Quadratic Function y = n^2";
run;
*please run this above section to print the graph and check TY;

*Question 9.2, 9.6, 9.10, 9.12;
*9.2 Using the following lines of data, create a temporary SAS data set called ThreeDates. Each line of data contains three dates, the first two in the form mm/dd/yyyy and the last in the form of a two-digit day, a three-character month abbreviation, followed by a four-digit year. Name the three date variables Date, Date2, and Date3. Format all three using the MMDDYY10. format. Include in your data set the number of years from Date1 to Date2 (call it Year12) and the number of years from Date2 to Date3 (call it Year23). Round these values to the nearest year. Here are the lines of data (note that the columns do not line up):
01/03/1950 01/03/1960 03Jan1970
05/15/2000	05/15/2002	15May2003
10/10/1998 11/12/2000 25Dec2005;
data ThreeDates; *creates temporary dataset named ThreeDates;
  /* Set input delimiters to handle tabs */
    length line $50 Date1 Date2 Date3 8;
    format Date1 Date2 Date3 mmddyy10.;

	*Reads each full line as a string, including tabs;
    infile datalines truncover;
    input line $char50.;

    /* Use SCAN with space or tab delimiters */
    date1 = input(scan(line, 1, '09'x || ' '), mmddyy10.); *Extracts tokens using both tab and space as delimiters and Converts the extracted string tokens into SAS date values;
    date2 = input(scan(line, 2, '09'x || ' '), mmddyy10.); *Extracts tokens using both tab and space as delimiters and Converts the extracted string tokens into SAS date values;
    date3 = input(scan(line, 3, '09'x || ' '), date9.); *Extracts tokens using both tab and space as delimiters and Converts the extracted string tokens into SAS date values;
 *defines the inputs variable names and types;
    format Date1 Date2 Date3 mmddyy10.; *formats the inputs in common required format;
    drop line; *we no longer need the variable/column for line used to scan the uneven spacing in data input so we use drop function to remove from our original datset and let it work in background for above codes;
    /* Calculate the number of years from Date1 to Date2 (stored in var. Year12) */
    Year12 = round((Date2 - Date1) / 365.25, 1); * round function rounds off the year to whole number;
    
    /* Calculate the number of years from Date2 to Date3 (stored in var. Year23) */
    Year23 = round((Date3 - Date2) / 365.25, 1); * round function rounds off the year to whole number;
    
    /*writing the actual datalines into dataset - Each line represents a row of input data with three dates*/
    datalines;
01/03/1950 01/03/1960 03Jan1970
05/15/2000	05/15/2002	15May2003
10/10/1998 11/12/2000 25Dec2005
;
run;

/* Print the resulting data set to view the output */
proc print data=ThreeDates;
	title "Three Dates Data Set with Year Differences";
    title2 "Dates Formatted as MM/DD/YYYY with Rounded Year Calculations";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Three Dates Data Set with Year Differences					
					
Dates Formatted as MM/DD/YYYY with Rounded Year Calculations					
					
Obs	Date1	Date2	Date3	Year12	Year23
1	01/03/1950	01/03/1960	01/03/1970	10	10
2	05/15/2000	05/15/2002	05/15/2003	2	1
3	10/10/1998	11/12/2000	12/25/2005	2	5
*/
*9.6 Using the Medical data set, compute frequencies for the days of the week for the date of the visit (VisitDate). Supply a format for the days of the week and months of the year;
*defining formats for days of the week and months;
proc format;                 *using formats where required;
*naming formats below with value statement and defining all values to map following to that manually defined formats once and used later whenever we want;
	value dowfmt 
        1 = 'Sunday'
        2 = 'Monday'
        3 = 'Tuesday'
        4 = 'Wednesday'
        5 = 'Thursday'
        6 = 'Friday'
        7 = 'Saturday';

    value monthfmt
        1 = 'January'
        2 = 'February'
        3 = 'March'
        4 = 'April'
        5 = 'May'
        6 = 'June'
        7 = 'July'
        8 = 'August'
        9 = 'September'
        10 = 'October'
        11 = 'November'
        12 = 'December';
run;
*creating a new variable for day of week and month from VisitDate;
data Medical_Days;
    set data445.medical;
    DayOfWeek = weekday(VisitDate); * 1 = Sunday, 2 = Monday, ... used as in calculations;
    MonthOfYear = month(VisitDate); * 1 = January, 2 = February, ... used as in calculations;
	*we will use format function in proc freq procedure to display fomatted results;
run;
*Frequency table of days of the week;
proc freq data=Medical_Days;
    tables DayOfWeek / nocum;
    format DayOfWeek dowfmt.; *uses preformatted tables to convert numbers back to actual names of week;
	title "Frequency of Clinic Visits by Day of Week";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Frequency of Clinic Visits by Day of Week		
		
The FREQ Procedure		
		
DayOfWeek	Frequency	Percent
Sunday	1	16.67
Monday	1	16.67
Thursday	1	16.67
Friday	1	16.67
Saturday	2	33.33
*/
/*Frequencies for months of the year*/
proc freq data=Medical_Days;
    tables MonthOfYear / nocum;
	format MonthOfYear monthfmt.; *uses preformatted tables to convert numbers back to actual names of months;
    title "Frequency of Clinic Visits by Month of Year";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Frequency of Clinic Visits by Month of Year		
		
The FREQ Procedure		
		
MonthOfYear	Frequency	Percent
May	1	16.67
July	1	16.67
September	1	16.67
October	2	33.33
November	1	16.67
*/
/*Combined table showing both day and month frequencies*/
proc freq data=Medical_Days;
    tables DayOfWeek MonthOfYear / nocum;
	format DayOfWeek dowfmt. MonthOfYear monthfmt.; *uses preformatted tables to convert numbers back to actual names of week and months respectively;
    title "Combined Frequencies: Days of Week and Months of Year";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Combined Frequencies: Days of Week and Months of Year		
		
The FREQ Procedure		
		
DayOfWeek	Frequency	Percent
Sunday	1	16.67
Monday	1	16.67
Thursday	1	16.67
Friday	1	16.67
Saturday	2	33.33
		
MonthOfYear	Frequency	Percent
May	1	16.67
July	1	16.67
September	1	16.67
October	2	33.33
November	1	16.67
*/
*9.10 Using the Hosp data set, compute the number of months from the admission date (AdmitDate) and December 31, 2007 (call it MonthsDec). Also, compute the number of months from the admission date to today's date (call it MonthsToday). Use a date interval function to solve this problem. List the first 20 observations for your solution.;
data HospMonths;
    set data445.hosp;

    *compute number of full months from AdmitDate to Dec 31, 2007;
    MonthsDec = intck('month', AdmitDate, '31DEC2007'd); *intck function calculates the number of month boundaries crossed between two dates (does not account for partial months — it counts full month intervals);

	*compute number of full months from AdmitDate to today's date;
    MonthsToday = intck('month', AdmitDate, today());
run;
*to display the first 20 observations;
proc print data=HospMonths(obs=20); *"obs=" function limits the printing of dataset to sepcified number which is first "20" rows as required in qs;
    var Subject AdmitDate MonthsDec MonthsToday; *var statement to print relevant variables from fully developed "HospMonths" table;
    format AdmitDate mmddyy10.; *formats the SAS date in table to viewable US date format MM/DD/YYYY;
	title "Comparison of Month Calculation Methods";
    title2 "First 20 Observations";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Comparison of Month Calculation Methods				
				
First 20 Observations				
				
Obs	Subject	AdmitDate	MonthsDec	MonthsToday
1	1	03/28/2003	57	271
2	2	03/28/2003	57	271
3	3	03/28/2003	57	271
4	4	03/28/2003	57	271
5	5	08/03/2003	52	266
6	6	08/03/2003	52	266
7	7	08/03/2003	52	266
8	8	08/03/2003	52	266
9	9	08/03/2003	52	266
10	10	08/03/2003	52	266
11	11	03/25/2004	45	259
12	12	03/25/2004	45	259
13	13	03/25/2004	45	259
14	14	03/25/2004	45	259
15	15	03/25/2004	45	259
16	16	03/25/2004	45	259
17	17	03/25/2004	45	259
18	18	03/25/2004	45	259
19	19	07/12/2005	29	243
20	20	07/12/2005	29	243
*/
*9.12 You want to see each patient in the Medical data set on the same day of the week 5 weeks later they visited the clinic (the variable name is VisitDate). Provide a listing of the patient number (Patno), the visit date, and the date for the return visit.;
*program lines demonstrating the SAMEDAY of the week alignment with the INTNX function and return visit date calculation;
data MedicalReturn;
   set data445.medical;
   ReturnDate = intnx('week',VisitDate,5,'sameday'); *Using the INTNX function to compute dates 5 weeks after discharge;
   format ReturnDate date9.; *using format statement to compute date from numerical variable to some date format;
run;
proc print data=MedicalReturn;
format VisitDate date9.; *using same format to display visit date format;
    var Patno VisitDate ReturnDate;
	title "Return Visit Analysis";
    title2 "5 Weeks Later on Same Day of Week";
	title3 "listing of the patient number (Patno), the visit date, and the date for the return visit.";
run;
/*result (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Detailed Return Visit Analysis			
			
5 Weeks Later on Same Day of Week			
			
Obs	Patno	VisitDate	ReturnDate
1	1	21-Oct-06	25-Nov-06
2	3	01-Sep-06	06-Oct-06
3	2	01-Oct-06	05-Nov-06
4	4	11-Nov-06	16-Dec-06
5	7	01-May-06	05-Jun-06
6	50	06-Jul-06	10-Aug-06
*/
*if result observations contained more than 10 rows we could use (obs=10) fundtion with proc print statement here;
*Question 10.2, 10.4, 10.6, 10.10, 10.12;
*10.2 Using the SAS data set Hosp, create a temporary SAS data set called Monday2002, consisting of observations from Hosp where the admission date (AdmitDate) falls on a Monday and the year is 2002. Include in this new data set a variable called Age, computed as the person's age as of the admission date, rounded to the nearest year.;
data Monday2002;             *creates a temporary SAS dataset named Monday2002 in work library;
	set data445.hosp;        *reads all data from dataset hosp in data445 library;
	*In SAS, the yrdif() function calculates the precise difference in years between two dates — including fractional years. To round the result to the nearest year, we wrap the yrdif() function inside the round() function.;
	Age = round(yrdif(DOB,AdmitDate,'Actual')); *computes the exact age in years (with decimals) and rounds the value to the nearest integer (default rounding is to the nearest whole number);
	*now that we created another variable in the table we focus on 1st part of the question to filter all rows with Admit date in 2002 and falling on a Monday;
	if year(AdmitDate) = 2002 and weekday(AdmitDate) = 2; *if statement to filter, year(AdmitDate) to select only rows with AdmitDate year = 2002, "and" function to add another condition of filter = both must be true, and, weekday(admitdate) = 2 to select particular weekday defined in formats 2= monday;
run;
proc print data=Monday2002 (obs=10); *we use proc print staement with obs=10 here to display stored dataset from previous code and limiting to first 10 observations;
	title "Patients Admitted on Mondays in 2002";
    title2 "With Age Calculated as of Admission Date";
	title3 "Limited to first 10 observations for display/print";
run;
/* result
Patients Admitted on Mondays in 2002						
						
With Age Calculated as of Admission Date						
						
Limited to first 10 observations for display/print						
						
Obs	AdmitDate	quarter	DOB	DischrDate	Subject	Age
1	11/11/2002	3	10/01/1928	11/18/2002	48	74
2	11/11/2002	3	05/08/1940	11/19/2002	49	63
3	11/11/2002	3	09/26/1942	11/15/2002	50	60
4	07/22/2002	2	10/14/1986	07/25/2002	69	16
5	07/22/2002	2	09/05/1981	07/23/2002	70	21
6	10/14/2002	3	01/28/1961	10/20/2002	289	42
7	10/14/2002	3	04/25/1922	10/25/2002	290	80
8	10/14/2002	3	11/06/1948	10/29/2002	291	54
9	12/23/2002	3	09/07/1949	01/02/2003	303	53
10	12/23/2002	3	10/31/1927	12/26/2002	304	75
*/
*10.4 Using the SAS data set Bicycles, create two temporary SAS data sets as follows: Mountain_USA consists of all observations from Bicycles where Country is USA and Model is Mountain Bike, Road_France consists of all observations from Bicycles where Country is France and Model is Road Bike. Print these two data sets.;
data Mountain_USA; *creates first temporary dataset in work library using data statement;
	set data445.bicycles; *refers Bicycles dataset in data445 library defined for course;
	if country = "USA" and model = "Mountain Bike"; *"if" and "and" statements used to filter data based on conditions for required values of country and model in this part of qs;
run;
data Road_France; *creates second temporary dataset in work library using data statement;
	set data445.bicycles; *refers Bicycles dataset in data445 library defined for course;
	if country = "France" and model = "Road Bike"; *"if" and "and" statements used to filter data based on 2conditions for required values of country and model in this part of qs;
run;
*printing these 2 datasets using simple proc print statements, less number of observations already so no (obs = ...) statement required);
proc print data=Mountain_USA;
	title "Mountain Bikes from USA";
run;
/*result (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Mountain Bikes from USA						
						
Obs	Country	Model	Manuf	Units	UnitCost	TotalSales
1	USA	Mountain Bike	Trek	6000	$1,200	$7,200
2	USA	Mountain Bike	Cannondale	4000	$2,700	$10,800
*/
proc print data=Road_France;
	title "Road Bikes from France";
run;
/*result (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Road Bikes from France						
						
Obs	Country	Model	Manuf	Units	UnitCost	TotalSales
1	France	Road Bike	Trek	3400	$2,500	$8,500
2	France	Road Bike	Cannondale	900	$3,700	$3,330
*/
*10.6 Repeat Problem 5, except this time sort inventory and NewProducts first (create two temporary SAS data sets for the sorted observations). Next, create a new, temporary SAS data set (Updated) by Interleaving the two temporary, sorted SAS data sets. Print out the result.;
/*Sort both data sets by Model*/
proc sort data=DATA445.INVENTORY out=Inventory_Sorted_model;
    by Model;
run;
proc sort data=DATA445.NEWPRODUCTS out=NewProducts_Sorted_model;
    by Model;
run;
*Create Updated data set by interleaving the sorted data sets;
data Updated;
    set Inventory_Sorted_model NewProducts_Sorted_model;
run;
/*Print the final interleaved data set*/
proc print data=Updated;
    title "Updated Data Set - Interleaved of Inventory sorted by Model and NewProducts sorted by Model";
    title2 "Final interleaved dataset not sorted again";
run;
/*results
Updated Data Set - Interleaved of Inventory sorted by Model and NewProducts sorted by Model		
		
Final interleaved dataset not sorted again		
		
Obs	Model	Price
1	L776	$159.98
2	M123	$4.59
3	M567	$23.50
4	S776	$1.99
5	S888	$12.99
6	X999	$29.95
7	L939	$10.99
8	M135	$0.75
*/
*sorting inventory data by price;
*we first create a temporary dataset named inventory_sorted;
data inventory_sorted_price; *creates dataset in work library;
	set data445.inventory; *reads all inventory data from data445 library;
run;
*we use proc sort statement to sort this entire cloned dataset in inventory_sorted named dataset;
proc sort data=inventory_sorted_price; *initiating sorting of data being read from work library as named inventory_sorted;
	by Price; *required by statemnt defines which variable is being sorted;
run;
*now we are ready/prepared with sorting role of inventory dataset in temporary library (work) with name "inventory_sorted";
*sorting NewProducts data by price;
data NewProducts_sorted_price; *creates dataset in work library;
	set data445.NewProducts; *reads all NewProducts data from data445 library;
run;
*we use proc sort statement to sort this entire cloned dataset in NewProducts_sorted named dataset;
proc sort data=NewProducts_sorted_price; *initiating sorting of data being read from work library as named NewProducts_sorted;
	by Price; *required by statemnt defines which variable is being sorted;
run;
*interleaving the two sorted datasets;
data Updated2; *creates new dataset in work library to store interleaved data from previous steps;
	set inventory_sorted_price NewProducts_sorted_price; *multiple dataset mentioned inside set statement to interleave sorted datasets as required; 
run;
*printing results;
proc print data=Updated2;
	title "Updated Data Set 2 - Interleaved of Inventory sorted by Price and NewProducts sorted by Price";
    title2 "Final interleaved dataset not sorted again";
run;
/*results
Updated Data Set 2 - Interleaved of Inventory sorted by Price and NewProducts sorted by Price		
		
Final interleaved dataset not sorted again		
		
Obs	Model	Price
1	S776	$1.99
2	M123	$4.59
3	S888	$12.99
4	M567	$23.50
5	X999	$29.95
6	L776	$159.98
7	M135	$0.75
8	L939	$10.99
In this method since sorting was done before the final data is not completely sorted while both sorted tables appear sitting on top/bottom of one another like we see above 1-6 seems sorted (inventory data) merged with obs 7-8 from sorted NewProducts data*/
*10.10 Using the Purchase and Inventory data sets, provide a list of all Models (and the Price) that were not purchased.;
* Sorting both data sets by Model before merging;
proc sort data=data445.inventory;
    by Model;
run;
proc sort data=data445.purchase;
    by Model;
run;
*merging to select models that were not purchased;
data NotPurchased; *new work library dataset created to store our output;
*create temporary Boolean variables (1 = present, 0 = not present) for each dataset;
    merge data445.inventory (in=inInv)
          data445.purchase  (in=inPur);
    by Model;
    if inInv and not inPur; *if statemnt to keep only models from Inventory not found in Purchase;
run;
*The resulting dataset NotPurchased contains the Model and Price of items never purchased (found in purchase table);
*proc print to display the result;
proc print data=NotPurchased; *not using (obs=10) statement as we would like to see whole list based on nature of qs;
	title "Models Not Purchased";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Models Not Purchased				
				
Obs	Model	Price	CustNumber	Quantity
1	S776	$1.99	.	.
2	S888	$12.99	.	.
*/
/*10.12 You want to marge two SAS data sets, Demographic_ID and Survey, based on an identifier. In Demographic_ID, this identifier is called ID; in Survey1, the identifier is called Subj. Both are character variables*/
proc contents data=data445.demographic_id;
	title "descriptor part of proc contents data = demographic_id in data445 library, used for identifying len and type of variables";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
descriptor part of proc contents data = demographic_id in data445 library, used for identifying len and type of variables				
				
The CONTENTS Procedure				
				
Alphabetic List of Variables and Attributes				
#	Variable	Type	Len	Format
2	DOB	Num	8	MMDDYY10.
3	Gender	Char	1	
1	ID	Char	3	
*/
*above step proc contents done to check and match length and type of similar variables in other dataset to be merged;
proc contents data=data445.survey1;
	title "descriptor part of proc contents data = survey1 in data445 library, used for identifying len and type of variables";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
descriptor part of proc contents data = survey1 in data445 library, used for identifying len and type of variables			
			
The CONTENTS Procedure			
			
Alphabetic List of Variables and Attributes			
#	Variable	Type	Len
2	Q1	Char	1
3	Q2	Char	1
4	Q3	Char	1
5	Q4	Char	1
6	Q5	Char	1
1	Subj	Char	3
*/
*above step proc contents done to check data variable types and length, which must be same for merging table which has same named variables(like "id and "subj") to avoid multiple lengths warning and or truncate warnings;
*we see both "id" var from demographic_id dataset and "subj" var from survey1 dataset have same len and type so no changes needed;
*following codes will be to sort data based on ID (possibly again as its already sees sorted to be safe) for later merging with other dataset by ID variable;
proc sort data=data445.demographic_id;
	by id;
run;
*now we need not worry about sorting in last step of merging demographic_id dataset in library data445;
*further we will change "Subj" var name to "ID" as its the identifier variable asked in question and also sort it;
data survey1_clean_sorted; *data named survey1_clean_sorted created in work library which will be used to merge with data445.demographics_id data;
*this new dataset creation is expected since we change variable name in an existing dataset;
   set data445.survey1(rename=(Subj=ID)); *this step alone is sufficient to read and at same time rename identifier variable name from "Subj" to "ID" which will then be stored as defined dataset from data procedure;
	*we also saw from proc contents procedure no need to change type,length to match other dataset data445.demographic_id being merged with;
run;
proc contents data=survey1_clean_sorted;
	title "descriptor part of proc contents data = survey_clean_sorted, used for merge"; *actual sorting will be done later and does not affect results of this procedure;
run;
/*results
descriptor part of proc contents data = survey_clean_sorted, used for merge			
			
The CONTENTS Procedure			
			
Alphabetic List of Variables and Attributes			
#	Variable	Type	Len
1	ID	Char	3
2	Q1	Char	1
3	Q2	Char	1
4	Q3	Char	1
5	Q4	Char	1
6	Q5	Char	1
*/
*gives us confidence to merge two data sets survey1 which is now converted to survey1_clean_sorted to make variable name same for identifier and type and length now same for overlapping variables(ID) and no scope of warning;
*only thing we now actually have to sort the data (to be safe) use proc sort procedure to sort the stored data;
proc sort data=survey1_clean_sorted;
	by ID; *we use BY ID since variable name now in dataset is ID instead of Subj;
run;
*creating merged dataset with below data procedure;
data both_datasets_merged;
   merge data445.demographic_id (in=inDemo) survey1_clean_sorted (in=inSurv1);
   *datasets demographic_id in data 445 library and survey1_clean_sorted in work library both have id columns as identifier and common variables in both dataset (ID only) have same len and type, both datasets pre-sorted also;
   by ID; *this gives instructions to merge by ID;
   /*Track source of observations*/
    if inDemo and inSurv1 then Source = 'Both';
    else if inDemo then Source = 'Demographic Only';
    else if inSurv1 then Source = 'Survey1 Only';
run;
*using proc print to display resulting output table having merged both datasets;
proc print data=both_datasets_merged;
	title "Merged Demographic_ID and Survey1 Data";
run;
/*results (spacing may look different due to copy paste from SAS results to excel and then here but in results table they all look good)
Merged Demographic_ID and Survey1 Data									
									
Obs	ID	DOB	Gender	Q1	Q2	Q3	Q4	Q5	Source
1	1	10/10/1937	M	1	3	5	4	2	Both
2	2	07/12/1987	F	5	5	4	4	3	Both
3	3	.		2	1	2	1	1	Surv
4	4	01/05/2000	M	3	5	1	4	2	Both
5	5	06/04/1966	F	3	3	3	3	3	Both
*/
******END of Assignment 2*********************************************************************************************************************************