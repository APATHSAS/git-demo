cas casauto sessopts=(caslib=casuser metrics=true);

%let gateuserid=demo ;
%put My Userid is: &gateuserid ;
options msglevel=i ;

/* assign a BASE SAS libname */ 
libname indata ".";

/* save .sas7bdat file under user’s home directory */
data indata.prdsale(replace=yes); 
set sashelp.prdsale ; 
run;

cas casauto terminate;
