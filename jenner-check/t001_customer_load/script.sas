/* customer_load.sas — from SWATHI7706/SAS-Practice, run verbatim.
   A DATA step that reads two customer records from inline DATALINES.
   A PROC PRINT is added below so the loaded CUSTOMER dataset is
   visible in the listing output. */

data customer ;
     input id name $;
     datalines ;
1 John
2 Smith
;
run;

proc print data=customer;
run;
