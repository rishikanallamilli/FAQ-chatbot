#pull a base image
FROM python:3.12-slim

#create a working directory
WORKDIR /app

#copy files 
COPY . .

#install prerequisites/dependencies
RUN pip install -r requirements.txt

#expose the port
EXPOSE 8501
#run the application
CMD ["streamlit", "run", "chatbot.py", "--server.port=8501", "--server.address=0.0.0.0"]