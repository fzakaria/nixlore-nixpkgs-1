From: "sleepynix" <sleepynix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mediathekview: warnings about JVM parameters at launch and missing entry in GNOME applications grid
Date: Mon, 12 Feb 2024 09:49:28 +0000
Message-ID: <288255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288255
X-GitHub-Login: sleepynix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
mediathekview 14.0.0 doesn't create an entry/app icon in GNOME's application grid. Furthermore, in GNOME, when pressing alt-F2 and entering "mediathek" the program launches but shows warnings about incorrect or missing JVM parameters (see image below).

### Steps To Reproduce
Steps to reproduce the behavior:
1. In GNOME, press alt+F2, enter "mediathek" and press Enter
2. During launch a window opens with warnings about incorrect/missing JVM parameters (see image below)

### Expected behavior
There is an app icon in GNOME's applications menu/grid to start the program and if clicked, launches the program without any warnings and errors

### Screenshots
![mediathekview-warning](https://github.com/NixOS/nixpkgs/assets/159650851/ab7bcbbc-e78d-428b-b58f-0617ea233a46)

### Notify maintainers
@Moredread @avdv 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
- system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 23.11 (Tapir), 23.11.20240207.6832d0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288255
