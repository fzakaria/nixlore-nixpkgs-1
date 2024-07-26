From: "laycookie" <laycookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stuck at boot on "Network time syncronization"
Date: Fri, 26 Jul 2024 22:22:40 +0000
Message-ID: <330283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330283
X-GitHub-Login: laycookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Yesterday after rebuilding on unstable and attempting to reboot I got stuck at the boot screen on the message "Network Time Synchronization"

### Steps To Reproduce
Steps to reproduce the behavior:
1. Rebuild on unstable
2. Reboot

### Additional context
My gpu is gtx 1080 if that plays any importance.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
Unable to run this on boot so I booted into 24.05 and run it there
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.05 (Uakari), 24.05.20240724.d0907b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/svas0rbjm1vfiqhls8rmzcygwiwvcj32-source`
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330283
