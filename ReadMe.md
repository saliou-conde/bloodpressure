# 🚀 Blood Pressure Tracker – Production Setup

![Java](https://img.shields.io/badge/Java-21-orange?style=for-the-badge&logo=openjdk)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-4.0.0-brightgreen?style=for-the-badge&logo=springboot)
![Angular](https://img.shields.io/badge/Angular-20%2B-red?style=for-the-badge&logo=angular)
![Nginx](https://img.shields.io/badge/Nginx-Reverse%20Proxy-009639?style=for-the-badge&logo=nginx)
![Let's Encrypt](https://img.shields.io/badge/SSL-Let's%20Encrypt-003A70?style=for-the-badge&logo=letsencrypt)

This document describes the production deployment architecture for the **Blood Pressure Application** hosted on a **Linode VPS**, secured via **HTTPS (Let's Encrypt)**, accessible through **DuckDNS**, and orchestrated using an **Nginx Reverse Proxy**.

---

## 🏗 System Architecture

The application is built on a decoupled architecture where the Angular Frontend and Spring Boot Backend run as isolated local services behind an Nginx gateway.

* **Tech Stack:** Java 21, Spring Boot 4.0.0, PostgreSQL, Angular.
* **Domain Provider:** [DuckDNS](https://www.duckdns.org/) (`bloodpressure-sconde.duckdns.org`) pointing to the Linode Public IP.
* **Reverse Proxy:** **Nginx** (handles SSL termination, CORS, and request routing).
* **Frontend:** **Angular Container** running on `http://127.0.0.1:3000`
* **Backend:** **Spring Boot API** running on `http://127.0.0.1:9999`
* **SSL Certificate:** Automated certificate renewal via **Certbot (Let's Encrypt)**.

### 🌐 Architecture Diagram

```mermaid
graph TD
    Client[📱 Client / Browser] -->|HTTPS :443| DuckDNS[🌐 bloodpressure-sconde.duckdns.org]
    DuckDNS -->|Public IP| Nginx[🛡️ Nginx Reverse Proxy]
    
    subgraph Linode VPS Server
        Nginx -->|SSL Termination| Nginx
        Nginx -->|proxy_pass /| Frontend[🅰️ Angular App :3000]
        Nginx -->|proxy_pass /api/| Backend[🍃 Spring Boot API :9999]
    end