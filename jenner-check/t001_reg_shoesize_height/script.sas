/*Import the given data*/
/* Jenner bundle note: the original script read this table via INFILE from
   a SAS Studio path (/folders/myfolders/...) that only exists on the
   author's cloud workspace. Substituted with an inline DATALINES step
   carrying the same 28 rows (Size, Height, Sex) shown in the author's own
   "Original Data" PROC PRINT output, so the rest of the script — the
   male/female split, PROC REG, and PROC CORR steps — runs unmodified. */
Title 'Original Data';
data shoesize;
	INPUT Size Height Sex $;
	DATALINES;
6.5 66.0 F
9.0 68.0 F
8.5 64.5 F
8.5 65.0 F
10.5 70.0 M
7.0 64.0 F
9.5 70.0 F
9.0 71.0 F
13.0 72.0 M
7.5 64.0 F
10.5 74.5 M
8.5 67.0 F
12.0 71.0 M
10.5 71.0 M
13.0 77.0 M
11.5 72.0 M
8.5 59.0 F
5.0 62.0 F
10.0 72.0 M
6.5 66.0 F
7.5 64.0 F
8.5 67.0 M
10.5 73.0 M
8.5 69.0 F
10.5 72.0 M
11.0 70.0 M
9.0 69.0 M
13.0 70.0 M
;
RUN;

PROC PRINT data=shoesize;
	RUN;

/* A. Seperate Male and Female data into two tables.*/
Title 'Mens Data';
data shoesizeMen;
	SET shoesize;
	If Sex = "F" then Delete;

Proc PRINT data= shoesizeMen;
	RUN;

Title 'Females Data';
data shoesizeFemale;
	SET shoesize;
	If Sex = "M" then Delete;

Proc PRINT data= shoesizeFemale;
	RUN;

/* B. Determine the sample regression equation with shoe size as the predictor variable for height.*/
Title 'Mens Regression Line';
ods graphics on;
   proc reg data=shoesizeMen plots=residualbypredicted;
      model Height = Size / r clm cli;
      Footnote 'y-hat = 61.67176 + 0.89313x'; /*Added After Calculation for write up*/
   run;

/* C. Find and interpret the standard error of the estimate.*/
/*This portion of the assignment has been completed using the SSE which we were given in part B's Calculations and used in excel to calculate Se = sqrt(SSE/(n-1))*/
/*Roughly speaking, the predicted height of a male in the sample differs, on average, from the observed height by 2.155 .*/

/* D. Test whether shoe size is useful for predicting height.*/

/*I.Correlation*/
Title 'Correlation between Height and Size';
PROC CORR DATA= shoesizeMen fisher;
    VAR Size Height;
RUN;

/*Repeating b-j for Female Data Set.*/

Title 'Womens Regression Line';
ods graphics on;
   proc reg data=shoesizeFemale plots=residualbypredicted;
      model Height = Size / r clm cli;
      footnote 'y-hat = 55.725 + 1.267x'; /*added after calculation*/
   run;

/*I.Correlation*/
Title 'Correlation between Height and Size';
PROC CORR DATA= shoesizeFemale fisher;
    VAR Size Height;
RUN;
