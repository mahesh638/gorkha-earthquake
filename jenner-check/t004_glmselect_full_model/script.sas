/* Mock stand-in for foo.csv: 80 rows; every column named in the MODEL/CLASS statements below, with codes sampled at random. */
data new;
  call streaminit(11);
  do i=1 to 80;
    building_id=i;
    geo_level_1_id=ceil(rand("uniform")*5);
    geo_level_2_id=ceil(rand("uniform")*20);
    geo_level_3_id=ceil(rand("uniform")*40);
    count_floors_pre_eq=ceil(rand("uniform")*4);
    age=ceil(rand("uniform")*60);
    area_percentage=ceil(rand("uniform")*20);
    height_percentage=ceil(rand("uniform")*10);
    damage_grade=1+floor(rand("uniform")*3);
    has_superstructure_adobe_mud=floor(rand("uniform")*2);
    HSSMMS=floor(rand("uniform")*2);
    has_superstructure_stone_flag=floor(rand("uniform")*2);
    HSSCMS=floor(rand("uniform")*2);
    HSSMMB=floor(rand("uniform")*2);
    HSSCMB=floor(rand("uniform")*2);
    has_superstructure_timber=floor(rand("uniform")*2);
    has_superstructure_bamboo=floor(rand("uniform")*2);
    HSSRCNE=floor(rand("uniform")*2);
    has_superstructure_rc_engineered=floor(rand("uniform")*2);
    has_superstructure_other=floor(rand("uniform")*2);
    count_families=floor(rand("uniform")*2);
    has_secondary_use=floor(rand("uniform")*2);
    has_secondary_use_agriculture=floor(rand("uniform")*2);
    has_secondary_use_hotel=floor(rand("uniform")*2);
    has_secondary_use_rental=floor(rand("uniform")*2);
    has_secondary_use_institution=floor(rand("uniform")*2);
    has_secondary_use_school=floor(rand("uniform")*2);
    has_secondary_use_industry=floor(rand("uniform")*2);
    has_secondary_use_health_post=floor(rand("uniform")*2);
    has_secondary_use_gov_office=floor(rand("uniform")*2);
    has_secondary_use_use_police=floor(rand("uniform")*2);
    has_secondary_use_other=floor(rand("uniform")*2);
    land_surface_condition_n=floor(rand("uniform")*2);
    land_surface_condition_o=floor(rand("uniform")*2);
    land_surface_condition_t=floor(rand("uniform")*2);
    foundation_type_h=floor(rand("uniform")*2);
    foundation_type_i=floor(rand("uniform")*2);
    foundation_type_r=floor(rand("uniform")*2);
    foundation_type_u=floor(rand("uniform")*2);
    foundation_type_w=floor(rand("uniform")*2);
    roof_type_n=floor(rand("uniform")*2);
    roof_type_q=floor(rand("uniform")*2);
    roof_type_x=floor(rand("uniform")*2);
    ground_floor_type_f=floor(rand("uniform")*2);
    ground_floor_type_m=floor(rand("uniform")*2);
    ground_floor_type_v=floor(rand("uniform")*2);
    ground_floor_type_x=floor(rand("uniform")*2);
    ground_floor_type_z=floor(rand("uniform")*2);
    other_floor_type_j=floor(rand("uniform")*2);
    other_floor_type_q=floor(rand("uniform")*2);
    other_floor_type_s=floor(rand("uniform")*2);
    other_floor_type_x=floor(rand("uniform")*2);
    position_j=floor(rand("uniform")*2);
    position_o=floor(rand("uniform")*2);
    position_s=floor(rand("uniform")*2);
    position_t=floor(rand("uniform")*2);
    plan_configuration_a=floor(rand("uniform")*2);
    plan_configuration_c=floor(rand("uniform")*2);
    plan_configuration_d=floor(rand("uniform")*2);
    plan_configuration_f=floor(rand("uniform")*2);
    plan_configuration_m=floor(rand("uniform")*2);
    plan_configuration_n=floor(rand("uniform")*2);
    plan_configuration_o=floor(rand("uniform")*2);
    plan_configuration_q=floor(rand("uniform")*2);
    plan_configuration_s=floor(rand("uniform")*2);
    plan_configuration_u=floor(rand("uniform")*2);
    legal_ownership_status_a=floor(rand("uniform")*2);
    legal_ownership_status_r=floor(rand("uniform")*2);
    legal_ownership_status_v=floor(rand("uniform")*2);
    legal_ownership_status_w=floor(rand("uniform")*2);
    output;
  end;
  drop i;
run;
proc surveyselect data=new out=traintest seed=123 samprate=0.8 method=srs outall;
run;

proc glmselect data=traintest plots=all seed=123;
partition ROLE=selected(train='1' test='0'); 
class damage_grade has_superstructure_adobe_mud HSSMMS 
 has_superstructure_stone_flag HSSCMS  HSSMMB HSSCMB has_superstructure_timber 
 has_superstructure_bamboo HSSRCNE has_superstructure_rc_engineered has_superstructure_other 
 count_families has_secondary_use has_secondary_use_agriculture has_secondary_use_hotel 
 has_secondary_use_rental has_secondary_use_institution has_secondary_use_school has_secondary_use_industry 
 has_secondary_use_health_post has_secondary_use_gov_office has_secondary_use_use_police has_secondary_use_other 
 land_surface_condition_n land_surface_condition_o land_surface_condition_t foundation_type_h foundation_type_i 
 foundation_type_r foundation_type_u foundation_type_w roof_type_n roof_type_q roof_type_x ground_floor_type_f 
 ground_floor_type_m ground_floor_type_v ground_floor_type_x ground_floor_type_z other_floor_type_j other_floor_type_q 
 other_floor_type_s other_floor_type_x position_j position_o position_s position_t plan_configuration_a plan_configuration_c 
 plan_configuration_d plan_configuration_f plan_configuration_m plan_configuration_n 
 plan_configuration_o plan_configuration_q plan_configuration_s plan_configuration_u 
 legal_ownership_status_a legal_ownership_status_r legal_ownership_status_v 
 legal_ownership_status_w;
model damage_grade=building_id geo_level_1_id geo_level_2_id geo_level_3_id count_floors_pre_eq
 age area_percentage height_percentage has_superstructure_adobe_mud HSSMMS 
 has_superstructure_stone_flag HSSCMS  HSSMMB HSSCMB has_superstructure_timber 
 has_superstructure_bamboo HSSRCNE has_superstructure_rc_engineered has_superstructure_other 
 count_families has_secondary_use has_secondary_use_agriculture has_secondary_use_hotel 
 has_secondary_use_rental has_secondary_use_institution has_secondary_use_school has_secondary_use_industry 
 has_secondary_use_health_post has_secondary_use_gov_office has_secondary_use_use_police has_secondary_use_other 
 land_surface_condition_n land_surface_condition_o land_surface_condition_t foundation_type_h foundation_type_i 
 foundation_type_r foundation_type_u foundation_type_w roof_type_n roof_type_q roof_type_x ground_floor_type_f 
 ground_floor_type_m ground_floor_type_v ground_floor_type_x ground_floor_type_z other_floor_type_j other_floor_type_q 
 other_floor_type_s other_floor_type_x position_j position_o position_s position_t plan_configuration_a plan_configuration_c 
 plan_configuration_d plan_configuration_f plan_configuration_m plan_configuration_n 
 plan_configuration_o plan_configuration_q plan_configuration_s plan_configuration_u 
 legal_ownership_status_a legal_ownership_status_r legal_ownership_status_v 
 legal_ownership_status_w / selection=lar(choose=cv stop=none) cvmethod=random(10);
run; 
