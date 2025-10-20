# app.py
from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return "Hello from ECS Blue/Green!", 200

@app.route("/health")
def health():
    return "OK", 200
