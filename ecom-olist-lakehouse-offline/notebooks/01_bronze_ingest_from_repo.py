# Databricks notebook source
import os
ctx = dbutils.notebook.entry_point.getDbutils().notebook().getContext()
nb_path = ctx.notebookPath().get()
repo_root = nb_path.split("/notebooks")[0]
DATA_DIR = f"file:/Workspace{repo_root}/data"
print("Reading CSVs from:", DATA_DIR)

b_orders_raw       = spark.read.option("header", True).csv(f"{DATA_DIR}/orders.csv")
b_order_items_raw  = spark.read.option("header", True).csv(f"{DATA_DIR}/order_items.csv")
b_customers_raw    = spark.read.option("header", True).csv(f"{DATA_DIR}/customers.csv")
b_products_raw     = spark.read.option("header", True).csv(f"{DATA_DIR}/products.csv")
b_payments_raw     = spark.read.option("header", True).csv(f"{DATA_DIR}/payments.csv")

b_orders_raw.write.mode("overwrite").saveAsTable("b_orders_raw")
b_order_items_raw.write.mode("overwrite").saveAsTable("b_order_items_raw")
b_customers_raw.write.mode("overwrite").saveAsTable("b_customers_raw")
b_products_raw.write.mode("overwrite").saveAsTable("b_products_raw")
b_payments_raw.write.mode("overwrite").saveAsTable("b_payments_raw")

display(spark.table("b_orders_raw").limit(5))
