From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome fails to load correctly when loggin in with fingerprint
Date: Fri, 01 Mar 2024 16:03:37 +0000
Message-ID: <292606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292606
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Recently (unfortunate I'm sure sure exactly when) Gnome started having as issue where, when I login in after booting, if I login using my fingerprint Gnome doesn't load correctly. I'm just presented with a grey screen. My cursor is still interactive and clicking around the top edge opens a screwy looking version of the calendar and accessibility menu. However, if I fail the fingerprint check and login with my password everything works fine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Load [my NixOS config](https://git.sr.ht/~zethra/nixcfg)
2. Boot and attempt to login with fingerprint

### Expected behavior
Previously Gnome logged in fine with a fingerprint and would prompt to unlock the key ring after.

### Screenshots
Can't obtain due to bug

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 23.11 (Tapir), 23.11.20240228.c8e74c2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(sasha): `"nixos, nixpkgs"`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/home/sasha/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292606
