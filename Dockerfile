# Use an official lightweight Python image
FROM python:3.11-slim

# Set the working directory inside the container
WORKDIR /app

# Copy requirements first to leverage Docker layer caching
COPY requirements.txt .

# Install google-adk and other dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of your agent files into the container
COPY . .

# Expose the default port that 'adk web' uses (usually 5000 or 8000, we will map it explicitly)
EXPOSE 5000

# Run 'adk web' and bind it to 0.0.0.0 so it can accept external connections
CMD ["adk", "web", "--host", "0.0.0.0", "--port", "5000"]
