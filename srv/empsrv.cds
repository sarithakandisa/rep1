using emp.details as bd from '../db/emp';

service empsrv {
    @odata.draft.enabled
    entity Emp_Registry as select from bd.Emp_Registry;

    entity Department   as select from bd.Department;
}

annotate empsrv.Emp_Registry with @(UI: {
    /* ---------- LIST REPORT ---------- */
    LineItem                  : [
        {
            $Type     : 'UI.DataField',
            Value     : NAME
         
        },
        {
            $Type     : 'UI.DataField',
            Value     : EMAIL_ID
      
        },
        {
            $Type     : 'UI.DataField',
            Value     : DEPARTMENT
         
        }
    ],
    FieldGroup #BasicData     : {
        $Type: 'UI.FieldGroupType',

        Data : [
            {
                $Type: 'UI.DataField',
                Value: NAME,
                Label: 'NAME'
            },
            {
                $Type: 'UI.DataField',
                Value: EMAIL_ID,
                Label: 'EMAIL_ID'

            },
            {
                $Type: 'UI.DataField',
                Value: DEPARTMENT,
                Label: 'DEPARTMENT'
            },
        ]
    },
    FieldGroup #AdditionalInfo: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: createdBy,
                Label: 'Created By'
            },
            {
                $Type: 'UI.DataField',
                Value: createdAt,
                Label: 'Created On'
            },
            {
                $Type: 'UI.DataField',
                Value: modifiedBy,
                Label: 'Modified By'
            },
            {
                $Type: 'UI.DataField',
                Value: modifiedAt,
                Label: 'Modified On'
            }
        ]
    },

   


    /* ---------- OBJECT PAGE : FACETS ---------- */
    Facets : [
        {
        $Type : 'UI.ReferenceFacet',
        Label : 'Additional Information',
        Target : '@UI.FieldGroup#AdditionalInfo'
    },
    {
        $Type : 'UI.ReferenceFacet',
        Label : 'Basic Data',
        Target : '@UI.FieldGroup#BasicData'
    }
]
});
