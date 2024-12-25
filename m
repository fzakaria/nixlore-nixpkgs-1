From: "SamuelH98" <SamuelH98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: StartupWMClass missing in .desktop files from several packages
Date: Wed, 25 Dec 2024 00:20:52 +0000
Message-ID: <368029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368029
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

StartupWMClass in .desktop files missing from several packages causing the gnome dock to create new icons

## Steps To Reproduce

Steps to reproduce the behavior:

1. use gnome dock with one of these apps.

## Expected behavior

apps to stay grouped on the dock

## Screenshots

![image](https://github.com/user-attachments/assets/273551df-80bf-41d8-8bf2-552b9d912b1a)
 example discord:
![image](https://github.com/user-attachments/assets/4d25219c-0da3-46e6-ac07-6cced48ea5ba)
missing "StartupWMClass=discord" in the .desktop file.

## Additional context

list of packages that i know currently do this:
discord-canary
virt-manager
rog-control-center
themechanger

## Metadata
```
➜ ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 24.11 (Vicuna), 24.11.20241222.1807c2b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4hpdrd3qvj7nks3rrimqm2jdmcga8isc-source`
```
## Notify maintainers
@DontEatOreo
@fpletz
@k900
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368029
