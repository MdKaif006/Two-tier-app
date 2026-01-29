# Stage 1: Build
FROM python:3.9 AS build

# Set the working directory in the container
WORKDIR /app

#Install build dependencies 

RUN apt-get update && apt-get install -y \
    gcc default-libmysqlclient-dev pkg-config \
    && rm -rf /var/lib/apt/lists/* 

# Copy and install Python dependencies
COPY requirements.txt .

RUN pip install -r requirements.txt

# Stage 2: Runtime Stage  

FROM python:3.9-slim 

WORKDIR /app  
 

#Copy dependencies and application code from the build stage 

COPY --from=build /usr/local/lib/python3.9/site-packages/ /usr/local/lib/python3.9/site-packages/  

COPY . . 

CMD ["python", "app.py"] 
