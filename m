From: "alcelafranque" <alcelafranque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] proxmox-auto-install-assistant: init at 8.2.6
Date: Sun, 26 May 2024 02:49:29 +0000
Message-ID: <314740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314740
X-GitHub-Login: alcelafranque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Add proxmox custom installation image creation package


This tool lets you create proxmox ISOs for automatic installation.
[Automated_Installation Assistant_Tool](https://pve.proxmox.com/wiki/Automated_Installation#Assistant_Tool)


- Built on platform(s)
  - [x] x86_64-linux

- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = true`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/314740
base-commit: 30006917d1ff1ecc78a32e62e291b41f13597c31
