From: "SamuelH98" <SamuelH98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suspected Deadlock with supergfxd service options
Date: Wed, 21 Aug 2024 21:44:29 +0000
Message-ID: <336409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336409
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using the flake build system causes deadlock with supergfxd options if settings are changed 

### Steps To Reproduce
Steps to reproduce the behavior:
1. use supergfxd service options set an option example enable vfio
2. change another option with the service 
3. rebuild deadlock

### Expected behavior
No crash

Nixos unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336409
