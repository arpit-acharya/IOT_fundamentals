
# Network Protocols: Practical Guide for Selection and Usage

## 1. Layered Mental Model

```

Application Layer:   HTTP, WebSocket, MQTT, FTP, SSH
Security Layer:      TLS (SSL deprecated)
Transport Layer:     TCP, UDP
Network Layer:       IP

```

**Rule:**  
Secure systems = `Application Protocol + TLS + TCP`

---

## 2. Protocol Overview

| Protocol   | Layer        | Secure | Key Use Case                      | Notes |
|------------|-------------|--------|----------------------------------|------|
| TCP        | Transport    | No     | Reliable data transfer           | Ordered, retransmission |
| UDP        | Transport    | No     | Fast, real-time communication    | No reliability |
| TLS        | Security     | Yes    | Encryption layer                 | Used with other protocols |
| SSL        | Security     | No     | Deprecated                       | Do not use |
| HTTP       | Application  | No     | Web communication                | Plaintext |
| HTTPS      | Application  | Yes    | Secure web                       | HTTP over TLS |
| WebSocket  | Application  | No     | Real-time communication          | Starts as HTTP |
| WSS        | Application  | Yes    | Secure WebSocket                 | WebSocket over TLS |
| MQTT       | Application  | No     | IoT messaging                    | Lightweight |
| MQTTS      | Application  | Yes    | Secure IoT messaging             | MQTT over TLS |
| FTP        | Application  | No     | File transfer                    | Insecure |
| SSH        | Application  | Yes    | Remote access                    | Secure shell |

---

## 3. When to Use What

### Web Applications
- Use: **HTTPS**
- Why:
  - Encryption (TLS)
  - Browser requirement
  - Protects user data

**Never use HTTP in production**

---

### Real-Time Web Communication

#### Use WebSocket (WSS)
- Chat applications
- Live dashboards
- Notifications
- Multiplayer browser games

**Why:**
- Persistent connection
- Full-duplex (two-way)
- Low latency after connection setup

**Avoid if:**
- Simple request/response is enough

---

### IoT Systems

#### Use MQTT / MQTTS
- Sensors
- Embedded devices
- Low-bandwidth environments

**Why:**
- Lightweight
- Publish/Subscribe model
- Efficient over unstable networks

**Use MQTTS when:**
- Data must be secure
- Devices are exposed to the internet

---

### File Transfer

- Avoid: FTP
- Use:
  - SFTP (over SSH)
  - HTTPS-based uploads

---

### Remote Server Access

- Use: **SSH**
- Avoid: Telnet

**Why:**
- Encrypted communication
- Secure authentication

---

### High-Speed / Real-Time Systems

- Use: **UDP**
  - Video streaming
  - Voice calls
  - Online gaming

**Add security separately if needed (e.g., DTLS)**

---

## 4. WebSocket vs HTTP vs MQTT

| Feature        | HTTP        | WebSocket     | MQTT           |
|----------------|------------|--------------|----------------|
| Communication  | Request/Response | Full-duplex | Pub/Sub        |
| Connection     | Short-lived | Persistent   | Persistent     |
| Real-time      | Limited     | Strong       | Strong         |
| Overhead       | High        | Medium       | Low            |
| Typical Use    | APIs, web   | Live apps    | IoT systems    |

---

## 5. Secure vs Non-Secure

| Category        | Secure Examples     | Insecure Examples |
|-----------------|-------------------|-------------------|
| Web             | HTTPS              | HTTP              |
| Messaging       | MQTTS              | MQTT              |
| Realtime        | WSS                | WS                |
| Remote Access   | SSH                | Telnet            |
| File Transfer   | SFTP / FTPS        | FTP               |

---

## 6. Selection Decision Guide

### Step 1: Do you need encryption?
- Yes → Use TLS-based protocol (HTTPS, WSS, MQTTS, SSH)
- No → Only acceptable in controlled/internal environments

---

### Step 2: Communication pattern?

| Need                          | Use            |
|-------------------------------|----------------|
| Request/response              | HTTP/HTTPS     |
| Real-time bidirectional       | WebSocket/WSS  |
| Pub/Sub messaging             | MQTT/MQTTS     |

---

### Step 3: Environment?

| Environment        | Recommended Protocol |
|--------------------|---------------------|
| Browser            | HTTPS, WSS          |
| IoT devices        | MQTT / MQTTS        |
| Backend services   | HTTPS / gRPC (TLS)  |
| Internal systems   | TCP (with TLS if needed) |

---

### Step 4: Performance vs Reliability

| Requirement     | Choose |
|-----------------|--------|
| Reliability     | TCP    |
| Speed/low latency | UDP  |

---

## 7. Common Stacks

| Use Case              | Stack |
|----------------------|-------|
| Secure website       | HTTPS → TLS → TCP |
| Real-time web app    | WSS → TLS → TCP |
| IoT secure           | MQTTS → TLS → TCP |
| Remote server        | SSH → TCP |
| Video streaming      | UDP (+ optional security) |

---

## 8. Key Takeaways

- TLS is the foundation of modern security
- SSL is obsolete
- Always prefer secure variants (HTTPS, WSS, MQTTS)
- WebSocket is for real-time, not general APIs
- MQTT is specialized for IoT
- TCP ensures reliability; UDP ensures speed

---

## 9. Quick Reference

| Scenario                        | Use |
|--------------------------------|-----|
| Build a REST API               | HTTPS |
| Build a chat app               | WSS |
| Connect IoT devices            | MQTTS |
| Transfer files securely        | SFTP / HTTPS |
| Remote server access           | SSH |
| Real-time video/voice          | UDP (+ security layer) |

