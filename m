From: "MrScriptX" <MrScriptX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel panic on kernel 6.1.63 NixOS version 23.05
Date: Fri, 24 Nov 2023 10:18:07 +0000
Message-ID: <269603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269603
X-GitHub-Login: MrScriptX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When doing a nixos-rebuild switch, the kernel is being upgraded to version 6.1.63 which causes a kernel panic. I don't know if it's the kernel that is in cause, but building on the 23/11 was working fine. Building on the 24/11 does not work and nothing has change in the config file. The only difference I see is the kernel version.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run nixos-rebuild switch
2. reboot

### Expected behavior
I'm not aware of a way to prevent the kernel from being updated, but it would be nice as a temporary solution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269603
