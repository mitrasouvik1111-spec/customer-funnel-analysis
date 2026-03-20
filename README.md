# Customer Funnel Analysis

![SQL](https://img.shields.io/badge/SQL-BigQuery-4285F4?style=for-the-badge&logo=google-cloud&logoColor=white)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen?style=for-the-badge)
![Dataset](https://img.shields.io/badge/Dataset-5%2C000%20Users-orange?style=for-the-badge)
![Month](https://img.shields.io/badge/March-2026-blueviolet?style=for-the-badge)

**Author:** Souvik Mitra  
**Dataset:** `sql_practice.customer_funnel` — 5,000 users, event-level tracking  
**Tool:** Google BigQuery

---

## Overview

This project analyses how 5,000 users moved through a purchase funnel — from landing on the site to completing a buy. The data comes from event-level tracking in BigQuery covering five event types:

`page_view` → `add_to_cart` → `checkout_start` → `payment_info` → `purchase`

**Key finding:** the funnel performs well once someone adds to cart. The core problem is getting them there — only 31% of visitors add anything to cart, and that single drop-off is where most revenue is being lost.

---

## Funnel Results

| Stage | Users | Step Rate | Overall |
|-------|------:|:---------:|:-------:|
| Page View | 5,000 | — | 100% |
| Add to Cart | 1,553 | 31.06% | 31.1% |
| Checkout Start | 1,103 | 71.02% | 22.1% |
| Payment Info | 899 | 81.50% | 18.0% |
| **Purchase** | **826** | **91.88%** | **16.52%** |

---

## SQL Queries Covered

The file `project_1.sql` contains four analysis blocks:

| Query | What It Answers |
|-------|----------------|
| **Funnel Stages** | How many unique users reached each stage |
| **Conversion Rates** | Step-by-step and overall conversion percentages |
| **Traffic Source Breakdown** | Cart and purchase rates by acquisition channel (organic, paid, email, social) |
| **Time to Conversion** | Average minutes from page view → cart → purchase |
| **Revenue Analysis** | Total revenue, AOV, revenue per buyer, revenue per visitor |

---

## Key Results

### Traffic Source Performance

| Source | Views | Purchases | Purchase Rate | Cart→Purchase |
|--------|------:|:---------:|:-------------:|:-------------:|
| Organic | 2,038 | 343 | 17% | 51% |
| Paid Ads | 968 | 204 | 21% | 57% |
| **Email** | **522** | **177** | **34%** | **54%** |
| Social | 1,472 | 102 | 7% | 51% |

### Time to Conversion (buyers only)

| Journey | Avg Time |
|---------|:--------:|
| Page View → Add to Cart | 11.2 mins |
| Add to Cart → Purchase | 13.5 mins |
| **Full Journey** | **24.6 mins** |

### Revenue

| Metric | Value |
|--------|------:|
| Total Revenue | £87,975 |
| Average Order Value | £106.51 |
| Revenue per Visitor | £17.60 |

---

## How to Run

1. Open [Google BigQuery](https://console.cloud.google.com/bigquery)
2. Upload or connect your dataset as `sql_practice.customer_funnel`
3. Open `project_1.sql`
4. Run each query block separately (each is separated by `---` comments)

> **Note:** Update the project ID in the table references from `emerald-handler-489713-b6` to your own BigQuery project ID before running.

---

## Files

```
customer-funnel-analysis/
│
├── project_1.sql                   # All SQL queries
├── Customer_Funnel_Report_v3.docx  # Full written report with findings & recommendations
├── .gitignore
└── README.md
```

---

## Recommendations Summary

- **Fix product pages first** — 3,447 people left without adding to cart; the checkout is not the problem
- **Grow the email list** — email converts at 34%, nearly double organic, but has the smallest volume
- **Stop treating social as a conversion channel** — 7% purchase rate; use it for brand awareness only
- **Set cart abandonment triggers to fire within 30–45 minutes** — buyers convert in under 25 mins on average
- **Push AOV above £106** — free shipping threshold at £125–130 incentivises one extra item per order

---

## Dataset

Event-level data from Google BigQuery (`sql_practice.customer_funnel`).  
Fields include: `user_id`, `event_type`, `event_date`, `traffic_source`, `amount`.
