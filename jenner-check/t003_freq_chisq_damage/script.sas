/* Mock stand-in for foo.csv (the DrivenData Nepal earthquake file): 60 rows, same column names. */
data new;
  call streaminit(7);
  length foundation_type_r ground_floor_type_v roof_type_x $1;
  do i=1 to 60;
    building_id=i;
    foundation_type_r=substr('rhiuw',ceil(rand('uniform')*5),1);
    ground_floor_type_v=substr('fmvxz',ceil(rand('uniform')*5),1);
    roof_type_x=substr('nqx',ceil(rand('uniform')*3),1);
    HSSMMS=(rand('uniform')>0.5);
    HSSCMB=(rand('uniform')>0.7);
    damage_grade=1+floor(rand('uniform')*3);
    output;
  end;
  drop i;
run;
proc sort data=new; by ground_floor_type_v; run;
proc surveyselect data=new out=traintest seed=123 samprate=0.8 method=srs outall;
run;

proc freq; tables damage_grade*foundation_type_r/chisq; by ground_floor_type_v;
proc freq; tables damage_grade*ground_floor_type_v/chisq;
proc freq; tables damage_grade*HSSMMS/chisq;
proc freq; tables damage_grade*roof_type_x/chisq;
proc freq; tables damage_grade*HSSCMB/chisq;
