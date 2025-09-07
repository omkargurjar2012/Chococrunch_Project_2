import streamlit as st
import sqlite3
import pandas as pd

queries = {
    "Count products per brand": "SELECT brand, COUNT(*) as product_count FROM product_info GROUP BY brand ORDER BY product_count DESC LIMIT 10;",
    "Top 10 highest calorie products": "SELECT product_code, energy_kcal FROM nutrient_info ORDER BY energy_kcal DESC LIMIT 10;",
    "Products per calorie category": "SELECT calorie_category, COUNT(*) FROM derived_metrics GROUP BY calorie_category;"
}

st.title("🍫 ChocoCrunch Analytics Dashboard")
conn = sqlite3.connect('choco.db')

query_name = st.sidebar.selectbox("Choose a Query", list(queries.keys()))
st.header(query_name)
df = pd.read_sql_query(queries[query_name], conn)
st.dataframe(df)
conn.close()
