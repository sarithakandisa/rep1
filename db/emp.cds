namespace emp.details;
 
using {cuid , managed}from '@sap/cds/common';
 
entity Emp_Registry:cuid,managed{
    //key ID:string(30);
    NAME:String(30);
    EMAIL_ID:String(255);
    DEPARTMENT:String(30);
}
 
entity Department:cuid{
    NAME:String(255);
   
}