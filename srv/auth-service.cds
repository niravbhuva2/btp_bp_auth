using btp.a as ba from '../db/data-model';

service AuthorazationService {
    @requires: 'authenticated-user'
    entity NormalEntity as projection on ba.NormalEntity;

    @requires: 'Admin'
    @(restrict: [{grant: 'CREATE'}])
    entity AdminEntity  as projection on ba.AdminEntity;
}
