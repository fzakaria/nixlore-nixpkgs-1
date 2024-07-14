From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux 6.6.39 fails to mount /boot and setting up virtual console, freezing on startup
Date: Sun, 14 Jul 2024 07:48:58 +0000
Message-ID: <327048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327048
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to boot the system using Linux 6.6.39 (current unstable), the message on screen states "Mounting /boot..." and "Setting up Virtual Console...", eventually freezing after a couple of seconds. The system must be hard reset.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to Linux 6.6.39
2. Boot into new system

### Expected behavior
A working boot that presents me with a login screen

### Additional context
The problem is neither exhibited using Linux 6.6.37 (previous LTS in unstable) in nor with 6.9.9 (current -latest). My /boot is a FAT32 formatted partition marked as EFI BOOT.

### Notify maintainers
@TredwellGit @Ma27 @NeQuissimus @alyssais @thoughtpolice 

### Metadata

```
laser@powerbox ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.9, NixOS, 24.11 (Vicuna), 24.11.20240712.7e7c39e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qmh8bas1qni03drm0lnjas2azh7h87cn-source`
```

However, please note that this is with the working kernel as the command cannot be run when the bug is encountered.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327048
