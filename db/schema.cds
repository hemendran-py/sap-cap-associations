namespace acc.com.assocreport;

entity CustomerEntity {
    key customerID    : Integer;
    companyName       : String(100);
    contactProperty   : Integer;
    editedAt          : Timestamp @odata.etag;

    linkToContact : Association to ContactEntity
        on linkToContact.contactID = contactProperty;
}

entity ContactEntity {
    key contactID : Integer;
    contactName   : String(100);
    contactPhone  : String(20);
    editedAt          : Timestamp @odata.etag;
}   