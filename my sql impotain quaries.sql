use ecommerce_massive;


-- SELECT
--     DATE_FORMAT(order_datetime,'%Y-%m') AS months,

--     CASE
--         WHEN ROUND(
--             (
--                 SUM(item_discount_amount)
--                 - LAG(SUM(item_discount_amount)) OVER(
--                     ORDER BY YEAR(order_datetime), MONTH(order_datetime)
--                 )
--             )
--             / NULLIF(
--                 LAG(SUM(item_discount_amount)) OVER(
--                     ORDER BY YEAR(order_datetime), MONTH(order_datetime)
--                 ), 0
--             ) * 100,
--             2
--         ) < 5
--         THEN DATE_FORMAT(order_datetime,'%Y-%m')
--         ELSE NULL
--     END AS low_growth_months

-- FROM orders
-- GROUP BY
--     DATE_FORMAT(order_datetime,'%Y-%m'),
--     YEAR(order_datetime),
--     MONTH(order_datetime);


SELECT
    DATE_FORMAT(order_datetime,'%Y-%m') AS months,

    CASE
        WHEN ROUND(
            (
                SUM(item_discount_amount)
                - LAG(SUM(item_discount_amount)) OVER(
                    ORDER BY YEAR(order_datetime), MONTH(order_datetime)
                )
            )
            / NULLIF(
                LAG(SUM(item_discount_amount)) OVER(
                    ORDER BY YEAR(order_datetime), MONTH(order_datetime)
                ), 0
            ) * 100,
            2
        ) < 5

        THEN DATE_FORMAT(MIN(order_datetime),'%Y-%m')
        ELSE NULL
    END AS low_growth_months

FROM orders

GROUP BY
    DATE_FORMAT(order_datetime,'%Y-%m'),
    YEAR(order_datetime),
    MONTH(order_datetime);
