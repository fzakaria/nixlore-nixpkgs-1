From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: udiskie wants to mount loop device created by `system.etc.overlay`
Date: Sat, 28 Sep 2024 03:10:24 +0000
Message-ID: <344997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344997
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
udiskie prompts me to mount the /dev/loop0 device after booting up
![image](https://github.com/user-attachments/assets/d1cc52b3-80da-49f2-bec0-f76a4a57cdd0)

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable etc overlay and udiskie
2. reboot

### Expected behavior
udiskie does not prompt me to mount the device

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
loop devices are also shown in the tray menu
![image](https://github.com/user-attachments/assets/4556dfa2-7f30-4f91-8c4a-5ae7386ae313)

### Notify maintainers

@nikstur (git blame etc.nix)

@AndersonTorres
@dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11.20240926.28b5b8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - nixpkgs: `/nix/store/kfbkvmzm1a3raqd9z3zmpv8db1ffnydz-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344997
