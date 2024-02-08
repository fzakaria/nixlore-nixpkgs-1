From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.lunar-calendar: ImportError: lunarcal: could not load Lunar Calendar back-end: No JS module 'ChineseCalendar' found in search path
Date: Thu, 08 Feb 2024 17:13:46 +0000
Message-ID: <287274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287274
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`gnomeExtensions.lunar-calendar` is a GNOME extension that require extra tweaking to work. Specifically, it needs installing JS modules from [this repo](https://gitlab.gnome.org/Nei/ChineseCalendar/).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `gnomeExtensions.lunar-calendar` and reload GNOME shell.
2. Try to enable this GNOME extension and the error shows: `ImportError: lunarcal: could not load Lunar Calendar back-end: No JS module 'ChineseCalendar' found in search path`

### Notify maintainers

@piegamesde 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.76, NixOS, 23.11 (Tapir), 23.11.4030.9f2ee8c91ac4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287274
