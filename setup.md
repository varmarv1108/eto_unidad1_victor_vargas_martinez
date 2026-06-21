## Configuración del entorno

# 1. Crear entorno con conda (recomendado):
   conda create -n reto_u1 python=3.11 -y
   conda activate reto_u1

# 2. Instalar las dependencias necesarias (NumPy, Pandas, SQLAlchemy y Jupyter):
pip install -r requirements.txt

# 3. Archivos:
   - Coloca `ventas_techventas.csv` en la carpeta `data/`.
   - Abre Jupyter Notebook: jupyter notebook
   - Ejecuta los notebooks en orden: 01_numpy.ipynb -> 02_sql_discovery.ipynb -> 03_pandas_pipeline.ipynb

# 4. Notas:
   - Todos los notebooks deben correr con "Kernel -> Restart & Run All".
   - No modifiques el archivo original `ventas_techventas.csv`.