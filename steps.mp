 Deployment on AWS EC2 (Ubuntu + Nginx)
1. Connect to the EC2 Instance via SSH
chmod 400 "your-key.pem"
ssh -i "your-key.pem" ubuntu@<YOUR_EC2_PUBLIC_DNS>


 2. Update System Packages

sudo apt update -y


 3. Install Nginx

sudo apt install nginx -y


 4. Verify Nginx Version and Running Status

nginx -v
systemctl status nginx


 5. Enable Nginx to Start on Boot

sudo systemctl enable nginx


 6. Check the Default Nginx Web Root

ls /var/www/html/
cat /var/www/html/index.nginx-debian.html


 7. Verify Git and Clone the Repository
git --version
git clone [https://github.com/abdulaleemr2-code/Class-3.git](https://github.com/abdulaleemr2-code/Class-3.git)


 8. Remove the Default Nginx Welcome Page
sudo rm /var/www/html/index.nginx-debian.html

9. Copy Project Files to the Web Root and Verify
sudo cp -r /home/ubuntu/Class-3/* /var/www/html/
ls /var/www/html/


10. Reload Nginx to Serve the Live App
**sudo systemctl reload nginx.service**


 11. Verify the Live Deployment
