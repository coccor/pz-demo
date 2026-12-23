-- PipelineX live check of Report to the git host (2026-12-23); safe to discard.
INSERT INTO {{ sink('lake', 'order_totals', strategy: 'replace', format: 'csv') }}
select customer_id, sum(amount) as total
from {{ ref('stg_orders') }}
group by customer_id
