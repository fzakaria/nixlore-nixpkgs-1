From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nerd-fonts broken in gnome after the split
Date: Mon, 02 Dec 2024 23:58:33 +0000
Message-ID: <361264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361264
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

the nerd-fonts splitting / change broke nerd fonts on gnome

## Steps To Reproduce

Steps to reproduce the behavior:

1. use gnome
2. try to select or use/select nerd font in for example gnome-tweaks

## Expected behavior

Nerd Fonts working

## Screenshots

![image](https://github.com/user-attachments/assets/36489b6d-1b64-4ef8-b3c8-c4f2ce0f1265)

## Additional context

## Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1-cachyos, NixOS, 25.05 (Warbler), 25.05.20241201.ac35b10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source`

~ took 5s
❯
```
## Notify maintainers

@doronbehar @rc-zb

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361264
