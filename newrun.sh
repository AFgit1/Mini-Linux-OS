# make executable
chmod +x scripts/build-tinydebian.sh
# run (will install packages, require ~15GB free, and take a long time)
sudo bash scripts/build-tinydebian.sh
sudo mkdir -p /usr/share/keyrings
curl -fsSL https://dl.yarnpkg.com/debian/pubkey.gpg | sudo gpg --dearmor -o /usr/share/keyrings/yarn-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/yarn-archive-keyring.gpg] https://dl.yarnpkg.com/debian/ stable main" | sudo tee /etc/apt/sources.list.d/yarn.list
sudo apt-get update -o Acquire::ForceIPv4=true
sudo bash scripts/build-tinydebian.sh
#zip into parts with max size of 50m into zip/
# zip -s 50m -r ./zip/tinydebian.zip /root/tiny-debian-build/TinyDebian-amd64.iso
sudo zip -s 50m -r output.zip /root/tiny-debian-build/TinyDebian-amd64.iso