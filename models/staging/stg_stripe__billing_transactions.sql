{{
    config(
        materialized = 'incremental',
        unique_key = 'transaction_id'
    )
}}

with src as (
    select * from {{source('carved_rock_fitness', 'billing_transactions')}}
),

columns_renamed as (
    select 
        ID as transaction_id,
        CUSTOMER_ID,
        MEMBERSHIP_ID as product_id,
        LOCATION_ID,
        BILLED_MONTH as build_year_month,
        cast(split(build_year_month, '-')[0] as int) as billed_year,
        cast(split(build_year_month, '-')[1] as int) as billed_month,
        AMOUNT_USD,
        --STATUS as payment_status,
        CREATED_AT as transaction_created_at
    from src
)

select * from columns_renamed
{% if is_incremental() %}
where transaction_created_at > (select max(transaction_created_at) from {{  this }})
{% endif %}