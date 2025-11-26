# 🛠️ CretOps

**CretOps** is the central repository for Infrastructure-as-Code, system administration scripts, and server provisioning templates within the Cret ecosystem.

This repository focuses on **Linux server management, deployment, and essential CLI utilities**.

## 📂 Structure

The repository is organized by function:

* **`/tools`** - Standalone installation scripts and utility helpers.
* **`/provisioning`** - Configuration files for OS installations (Debian Preseed, Cloud-init).
* **`/maintenance`** - Scripts for system maintenance, cleanup, and updates.

---

## 🚀 Usage Example: Tool Installation

You can execute scripts directly from this repository without manually downloading them first.

**Example: Installing Microsoft Edit (msedit)**
The following command demonstrates how to install the modern `msedit` TUI editor (clean binary installation) using the script provided in the `/tools` directory:

```bash
curl -sSfL https://raw.githubusercontent.com/yveslaurentcreton/CretOps/main/tools/install-msedit.sh | bash
```
