From: "Noratrieb" <Noratrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some displays not recognized anymore after update
Date: Fri, 29 Mar 2024 09:33:52 +0000
Message-ID: <299944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299944
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Only one of my three displays is recognized and displays anything. `xrandr` only showed that one display. The non-working displays were connected with display port, the working one was HDMI.

This happened after updating (I am on unstable): https://github.com/Nilstrieb/nixos/commit/3039fb6454aeae6730d5d1fabc895cc25dbb1fdd

I will attempt to bisect the regression.

### Steps To Reproduce
Steps to reproduce the behavior:
I don't really have concise steps to reproduce, it happened when upgrading from 20f77aa09916374aa3141cbc605c955626762c9a to 2726f127c15a4cc9810843b96cad73c7eb39e443. I use X11 with GNOME.

### Expected behavior
All 3 displays are working.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
# This is the working version, as I can't properly show the non-working one.
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05.20240321.20f77aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - channels(nils): `"nixos"`
 - nixpkgs: `/nix/store/wa8lhchql76i6czzvad3bqz6lvnjnbr5-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299944
