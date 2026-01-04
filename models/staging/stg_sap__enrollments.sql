with source as (
    
    select * from {{source('carved_rock_fitness', 'enrollments')}}

),

columns_renamed as (

    select
        id as enrollment_id,
        customer_id,
        membership_id as product_id,
        location_id,
        enrolled_at,
        cancelled_at,
        try_cast(is_active as boolean) as is_active
    from source

)

select * from columns_renamed
