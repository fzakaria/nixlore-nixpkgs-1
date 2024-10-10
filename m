From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: furnace: missing zenity/kdialog dependency
Date: Thu, 10 Oct 2024 15:26:05 +0000
Message-ID: <347757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347757
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Can't save in furnace if zenity or kdialog is not installed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run furnace without zenity or kdialog installed

### Expected behavior
Zenity or kdialog should be given to the furnace, based on which DE is installed (in case of WMs, the smallest thing)

### Screenshots
![20241010_22h24m06s_grim](https://github.com/user-attachments/assets/f6b1f156-f449-433b-a7c0-ffdf7fa984a9)

### Additional context

...

### Notify maintainers

@OPNA2608 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41-rt37, NixOS, 24.11 (Vicuna), 24.11.20240728.52ec9ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(user): `""`
 - nixpkgs: `/nix/store/bcghcr9qwqmanpds017w75mcqda4fgab-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347757
