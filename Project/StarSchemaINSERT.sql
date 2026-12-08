delete from price_fact;
delete from date_dim;
delete from instrument_dim;

insert into date_dim (date_key, time_stamp, cal_date, hour_of_day, day_of_week,
                      month_num, quarter_num, year_num)
select date_seq.nextval,
       ts,
       trunc(ts),
       to_number(to_char(ts, 'HH24')),
       trim(to_char(ts, 'DAY', 'NLS_DATE_LANGUAGE=ENGLISH')),
       extract(month from ts),
       to_number(to_char(ts, 'Q')),
       extract(year from ts)
from (
  select date '2020-08-03' + (level - 1) * interval '5' minute as ts
  from dual
  connect by date '2020-08-03' + (level - 1) * interval '5' minute < date '2026-03-04'
)
where to_number(to_char(ts, 'HH24')) between 4 and 19;

-- fill instrument dim with bond csv
insert into instrument_dim (instrument_key, instrument_symbol, instrument_type, maturity_years)
  values (instrument_seq.nextval, 'US13W', 'BOND', 0.25);

insert into instrument_dim (instrument_key, instrument_symbol, instrument_type, maturity_years)
  values (instrument_seq.nextval, 'US5Y', 'BOND', 5);

insert into instrument_dim (instrument_key, instrument_symbol, instrument_type, maturity_years)
  values (instrument_seq.nextval, 'US10Y', 'BOND', 10);
  
commit;