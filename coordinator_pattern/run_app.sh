#!/bin/bash

sudo apt-get update -y && sudo apt-get upgrade -y
sudo apt install python3-dev python3-pip python3-venv -y
 # Only create a virtual environment if it does not exist
if [ ! -d ".venv" ]; then
  python3 -m venv .venv 
fi

. .venv/bin/activate  

pip install -r requirements.txt

adk web --port 8000 --host 0.0.0.0 .
