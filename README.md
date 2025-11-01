# ⚙️ Linux Backup Automation

This project automates the backup and restore process for a web application running on a Linux server.  
It uses a **Bash script** and **cron job scheduling** to ensure regular, reliable, and restorable backups — just like a real-world DevOps setup.

---

## 🧩 Project Scenario

As a DevOps engineer managing a web application on an EC2 instance, the goals were to:
- Back up the website folder located at `/home/ec2-user/website`.
- Store backups under `/home/ec2-user/backups`.
- Automate the backup using a **cron job**.
- Simulate a restore after deletion to validate recovery reliability.

This project was part of my **DevOps training and hands-on lab work**, simulating real-life automation tasks in Linux.

---

## 📂 Project Structure

linux-backup-automation/
│
├── backup_script.sh # Main Bash script for backup & restore
├── LICENSE # MIT License
└── README.md # Project documentation

---

## ⚙️ How It Works

1. **Backup Creation**
   - Compresses `/home/ec2-user/website` into a timestamped `.tar.gz` file.
   - Saves it under `/home/ec2-user/backups`.

2. **Automation**
   - The backup runs daily at 4:00 AM via cron:
     ```bash
     0 4 * * * /home/ec2-user/backup_script.sh backup
     ```

3. **Restore Simulation**
   - You can restore the deleted files using:
     ```bash
     ./backup_script.sh restore
     ```

---

## 🧠 Skills Demonstrated
- Linux Administration  
- Bash Scripting  
- Cron Job Scheduling  
- File System & Backup Management  
- DevOps Process Automation  
- Version Control (Git & GitHub)

---

## 🚀 Future Enhancements
- Send notifications (email or Slack) after backup completion.  
- Sync backups automatically to **AWS S3** for cloud storage.  
- Extend script for multiple environments (dev/staging/prod).  

---

## 👨‍💻 About Me

I'm **Uko Eno**, an aspiring **DevOps Engineer** based in **Cape Town, South Africa**.  
I hold an **AWS Certified Solutions Architect – Associate** certification and am currently deepening my DevOps skills through practical projects covering:

- Linux, Git, and GitHub  
- Jenkins pipelines & CI/CD  
- Docker & Kubernetes  
- Infrastructure as Code (Ansible, Terraform)  
- AWS Cloud Operations  

My mission is to combine automation, cloud computing, and reliability engineering to help businesses build and maintain scalable infrastructure.

📫 **Let’s connect:**
- 🌐 [GitHub Profile](https://github.com/ukoeno-devops)
- 💼 [LinkedIn](#) ← (www.linkedin.com/in/enoukom)
- 🧰 [More DevOps Projects Coming Soon!](https://github.com/ukoeno-devops?tab=repositories)

---

## 📜 License
This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

