From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm: crashes sometimes when launching the window manager
Date: Tue, 27 Feb 2024 05:30:05 +0000
Message-ID: <291743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291743
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Gnome Desktop Manager (GDM) crashes sometimes when launching the window manager.

This is usually if you login "too fast", if you wait like 3 seconds and login, it's ok which is the weird part!

### Steps To Reproduce
Steps to reproduce the behavior:
1. Login to GDM (In <3 seconds)
2. The window manager crashes and puts you back to GDM

### Expected behavior
It should not crash

### Notify maintainers

@wozeparrot
@amaxine @hedning @dasj19

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[jh-devv@luminara:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 24.05 (Uakari), 24.05.20240224.73de017`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/gzv0nsm8d5js3wzq2mr1sv9lfp1iyail-source`
```
---

Sincerely,
Sofie

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291743
