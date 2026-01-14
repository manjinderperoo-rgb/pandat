
sudo apt update
sudo apt install -y python3-venv

python3 -m venv venv


source venv/bin/activate

echo ">>> Upgrading pip, setuptools, wheel..."
pip install --upgrade pip setuptools wheel

echo ">>> Installing main dependencies..."
pip install python-dotenv cryptography httpx
pip install "python-telegram-bot<23,>=22.0"
pip install instagrapi

echo ">>> Installing Playwright + stealth..."
pip install playwright
pip install "playwright-stealth==1.0.6"

echo ">>> Running Playwright installers..."
playwright install
playwright install-deps

echo ">>> Installing extra dependencies..."
pip install setuptools
pip install psutil

echo ">>> Running spbot5.py..."
python3 spbot5.py