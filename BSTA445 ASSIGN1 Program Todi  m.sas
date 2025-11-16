/*	Assignment No. 1		     % contribution    Which question solved?
	Name	Shubham Todi	           100%           Ques1-Ques5
	Name	Evan Shibata               100%	          Ques1-Ques5
	Name	Cyrus Chinoy               100%           Ques1-Ques5
Name	__Noe Gabison___________100%________ ______Ques1-Ques4_____	
	Mark	 			_____45_____/____46_______
*/ 

*Defining and building libraries - as requirements of the set of questions;
LIBNAME data445 "C:\445\Course_data";
LIBNAME Assign1 "C:\445\Course_data";

*using course defined pre formatted options if required in any section;
options fmtsearch=(data445);
Options fullstimer SYMBOLGEN MPRINT;

* Question 2;
*Question 2.a debugging code and formatting salary;
data work.newemps;
/* debugging code statement
input First_Name Last_Name $
   Job_Title $ Salary $; */
input First_Name$ Last_Name$ Job_Title$ Salary;
*formatting salary we use following datalines;
format Salary dollar10.2;
datalines;
Steven Worton Auditor 40450
Merle Hieds Trainee 24025
John Smith Manager 35666
;
run;
/*Types: 'First_name', 'Last_name', and 'Job_Title' are character types, while 'Salary' is a number
Length: All variables in the dataset have a length of 8
Format: 'Salary' has a format of dollar10.2 to show a '$' sign and 2 deciamls*/

*Question 2b;
*printing data using proc print statement;
proc print data=work.newemps;
run;

*Question 2c;
*printinting descriptor part of data using proc contents;
proc contents data=work.newemps ;
run;

*Question 3a;
*defining formats for this question which will be used later;
proc format;
value $Gender 'M' = 'Male'
                 'F' = 'Female';
*Likert is a name given and defined in below code lines in order to
format the survey response from numbers(not so useful) to sentences(can be used to see real meaning);
value $Likert '1' = 'Strongly agree'
                 '2' = 'Agree'
                 '3' = 'No opinion'
                 '4' = 'Disagree'
				 ' ' = 'Not entered'
                 '5' = 'Strongly disagree';
run;
*inputting data with datalines give inside of code;
data Assign1.Survey2007;
input  	Age Gender$ Ques1$1.0 Ques2$1.0 Ques3$1.0 Ques4$1.0 Ques5$1.0;
datalines;
23 M  5243
30 F 11123
42 M 23555
48 F 55531
55 F 4 232
62 F 3333 
68 M 4412 
;
run;
*printing formatted and labbel data;
proc print data=assign1.survey2007;
 label Age    = 'Age as of 9/28/2025'
		 Gender = 'Gender'
         Ques1  = 'Ques 1'
         Ques2  = 'Ques 2'
         Ques3  = 'Ques 3'
         Ques4  = 'Ques 4'
         Ques5  = 'Ques 5';
	*below code helsp us to display results in defined formats;
   format 	Age         Age.
			Gender      $Gender.
          Ques1 $Likert.0
			Ques2 $Likert.0
			Ques3 $Likert.0
			Ques4 $Likert.0
			Ques5 $Likert.0;
run;
/*The dataset is printed showing the responses with clear labels and titles*/

*Question 3b;
*we create a new data set for this part 
using 'where' and 'and' functions to filter data 
read from set statement built in part 3a; 
data subset_3b;
   set assign1.survey2007(where=(Gender = 'F' and (Age gt 40 and (Ques1='5' and (Ques3='5')))));   *where works as an option of set;
proc print data=subset_3b;
run;

/*Question 5a1*/
proc contents data=data445.customer_orders_A1;
run;
proc freq data=data445.customer_orders_A1 order=freq;
   tables order_type / nocum;
   title 'Frequency Distribution of Order Type';
run;
proc freq data=data445.customer_orders_A1 order=freq;
   tables quantity / nocum;
   title 'Frequency Distribution of Quantity';
run;
/*Order Type 1 is the most common, accounting for over half of all orders with 52.51%
Order Type 2 follows with 27.55%, while Order Type 3 makes up the smallest share at 19.94%
The distribution is right-skewed toward Order Type 1
48.14% of orders consist of only 1 item
35.22% of orders consist of only 2 items
The quantity distribution is heavily right-skewed which may suggest there's low variability in volume purchased*/

/*Question 5a2*/
data orders_grouped;
  set data445.customer_orders_A1;
  if quantity = 1 then Quantity_Group = 'Single';
  else if quantity >= 2 then Quantity_Group = 'Multiple';
run;

proc freq data=orders_grouped;
  tables order_type * Quantity_Group / nocol nopercent norow;
  title 'Order Type vs Quantity Category (Single vs Multiple)';
run;
/*Order Type 1 has slighlty more orders with only single items (168 to 156)
Order Type 2 has slightly more orders with multiple items (90 to 80)
Order Type 3 has significantly more orders with multiple items than single items (74 to 49)*/

*KD: Use Raw and column %s  - see the solutions
-1;

/*Question 5b*/
/*Histogram and stats for CostPrice_Per_Unit*/
proc univariate data=data445.customer_orders_A1;
  var CostPrice_Per_Unit;
  histogram CostPrice_Per_Unit / normal;
  title 'Distribution of CostPrice_Per_Unit';
run;
/*Histogram and stats for Total_Retail_Price*/
proc univariate data=data445.customer_orders_A1;
  var Total_Retail_Price;
  histogram Total_Retail_Price / normal;
  title 'Distribution of Total_Retail_Price';
run;

*Questions from Ron Cody’s textbook (2nd ed);
*Textbook Quetion 3.6;
/*Step1 create a temporary dataset = Bank, using the input statement*/
data Bank;
	input	Name $ 1-15 Acct $ 16-20 Balance 21-26 Rate 27-30;
		Interest = Balance * Rate;
datalines;
Philip Jones   V1234   4322.32 0.037
Nathan Philips V1399  15202.45 0.042
Shu Lu         W8892 451233.45 0.038
Betty Boop     V7677  50002.78 0.040
;
run;

/*Step 2 print dataset using proc print*/
proc print data=Bank noobs;
run;
			
*Textbook Quetion 3.10;
*creating the dataset with given input formatting table;
data Stocks;
   infile 'C:\445\Course_data\Stockprices.txt'; *infile statement used for importing data from .txt file stored in given path;
   input @1  Subj         $4.
         @5  PurDate      MMDDYY10.					/*informat: I tell SAS how to read the variable as a date variable*/
         @15 PurPrice     $6. 
         @21 Number       4.
		 @25 SellDate 	  MMDDYY10.	
		 @35 SellPrice    $6.;
 
		 TotalPur=Number*(input(PurPrice,dollar4.2)); *we use input statement inside computation formula to work with numbers for calculation in backend on SAS;
		 TotalSell=Number*(input(SellPrice,dollar4.2));
		 Profit=TotalSell-TotalPur;

	format PurDate MMDDYY10.
			SellDate MMDDYY10.;
run;

proc print data=Stocks;
run;

*Textbook Question 5.2;
*Checking variables len and format;
*following data set was not good so commented
proc contents data=data445.voter
run;
*checking voternew dataset which seems correct used in 17.4 as well;
proc contents data=data445.voternew;
run;

*Regrouping values using proc format;
proc format;
   value $Three '1'   = 'Generally Disagree'
   				'2'   = 'Generally Disagree'
                '3'   = 'No opinion'
                '4'   = 'Generally Agree'
				'5'   = 'Generally Agree';
run;
data voternew_freq;
	set data445.voternew;
	format Ques1-Ques4 $Three.
	;
run;
proc freq data=voternew_freq;
	table Ques1-Ques4;
run;
*Textbook Question 5.4;
*making permananet SAS dataset;
*correction - using right dataset = voternew;

data data445.voternew_perm;
	set data445.voternew;
run;
*making library for formats and defining correct formats;
*using proc format, fmtlib and value;
proc format library=data445 fmtlib;
   select Age $Party $Three;
   	  value Age low-29  = 'Less than 30'
             30-50   = '30 to 50'
             51-high = '51+';
   	  value $Party 'D' = 'Democratic'
	  				'R' = 'Republican';
      value $Three '1'   = 'Generally Disagree'
   				'2'   = 'Generally Disagree'
                '3'   = 'No opinion'
                '4'   = 'Generally Agree'
				'5'   = 'Generally Agree';
run;

*Textbook Question 6.2;
data Soccer;
	input Team : $20. Win Losses;
datalines;
Readington 20 3
Raritan 10 10
Branchburg 3 18
Somerville 5 18
;
options nodate nonumber;
title;
ods listing close;
ods csvall file='C:\445\Course_data\Soccer.csv';
proc print data=Soccer noobs;
run;

ods csvall close;
ods listing;
/*************************************************** 
   Note: We need to use the IMPORT Wizard first to
   create the data set WAGES_TEMPORARY.
   But the import wizard does not work due to SAS 9.4 not 
   reading xls without DBMS = xls option. So adding it as shown below.
	*/
PROC IMPORT OUT= data445.Soccer 
            DATAFILE= "C:\445\Course_data\Soccer.xls" 
            DBMS=EXCEL REPLACE;
RUN;

/*
KD: I didnt ask for th eimport.

ERROR: Connect: Class not registered
ERROR: Error in the LIBNAME statement.
ERROR: Connection Failed.  See log for details.

NOTE: The SAS System stopped processing this step because of errors.
*/

/*Textbook Question 16.2*/
data College;
    set data445.College;
run;
proc sort data=College; /*Sorting the data by schoolsize*/
    by SchoolSize;
run;
proc means data=College mean median maxdec=2; 
    var GPA ClassRank;
    by SchoolSize;
run;
/*Using a BY statement to find the mean and median GPA*/
proc means data=College mean median maxdec=2; 
    class SchoolSize;
    var GPA ClassRank;
run;
/*Using a CLASS statement to find the mean and median GPA*/

/*Textbook Question 16.4*/
proc format;
    value ClassRankCat
        0 - 50 = 'Bottom Half'
        51 - 74 = '3rd Quartile'
        75 - 100 = 'Top Quartile';
run;
/*Define a custom format for the Class Rankings*/
proc means data=College mean maxdec=2;
    class ClassRank;
    format ClassRank ClassRankCat.;
    var GPA;
run;
/*Use Proc means to sort the average GPA by Class Rank*/

/*Textbook Question 16.6*/
proc means data=College n nmiss mean min max chartype maxdec=2;
class Gender SchoolSize;
var ClassRank GPA;
output out=SummaryStats;
run;
/* Split into the required four datasets */ data Grand ByGender BySize Cell;
set SummaryStats;
/*Grand: overall (no class variables included) */
if type_ = 0 then output Grand;
/*ByGender: only Gender is included*/
else if type_ = 1 then output ByGender;
/*BySize: only SchoolSize is included*/ 
else if type_ = 2 then output BySize;
/*Cell: both Gender and Schoolsize included*/
else if type_ = 3 then output Cell;
run;

/*Textbook Question 17.2*/
data bloodpressure;
    set data445.bloodpressure;
run;
proc format;
    value agegroup
        low - 40   = '40 and younger'
        41  - 60   = '41 to 60'
        61  - high = '61 and older';
run;
/*Define the format for the variable Age*/
proc freq data=BloodPressure;
    tables Age / nocum nopercent;
    format Age agegroup.;
run;
/*Create a frequency table using the format, omitting cumulative and percent*/

/*Textbook Question 17.4*/
data voternew;
    set data445.voternew;
run;
proc freq data=Voternew;
    tables Party*Ques1 Party*Ques2 Party*Ques3 Party*Ques4 / norow nocol nopercent;
run;
/*Creates two-way frequency tables that shows the counts for questions 1-4*/

/*Textbook Question 17.6*/
proc tabulate data=College;
    class Gender Scholarship SchoolSize;
    tables gender, Scholarship*SchoolSize;
run;
/*Creates three-way frequency tables that shows scholarship and schoolsize for each gender*/