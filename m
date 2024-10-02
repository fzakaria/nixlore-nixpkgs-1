From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: goldwarden: desktop file missing icon
Date: Wed, 02 Oct 2024 10:02:13 +0000
Message-ID: <345901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345901
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Goldwarden doesn't have an icon in XDG app launchers.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install goldwarden
2. Open an app launcher & find it

### Expected behavior
Goldwarden should have an icon.

### Screenshots
![Goldwarden in GNOME's app launcher, with a generic icon](https://github.com/user-attachments/assets/35e54848-de5c-4d3e-bf94-be65ce222fe4)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@arthsmn

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11pre687049.06cf0e1da420`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345901
