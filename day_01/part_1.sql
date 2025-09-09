with calibration_document as (
select *
from read_csv('day_01/input.txt', columns = {'calibration_text': 'VARCHAR'})
),

calibration_table as (
select
    *,
        regexp_extract_all(calibration_text, '([0-9])') as calibration_digits,
        calibration_digits[1] as first_digit,
        calibration_digits[len(calibration_digits)] as last_digit,
        (first_digit || last_digit)::INTEGER as calibration_number
from calibration_document
)

select sum(calibration_number)
from calibration_table