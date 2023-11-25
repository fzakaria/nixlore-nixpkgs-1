From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify window can't be resized/interacted with
Date: Sat, 25 Nov 2023 05:12:51 +0000
Message-ID: <269790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269790
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Basically, see the screenshot. Also, none of the interactive elements can be clicked.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `pkgs.spotify` from unstable
2. Run Spotify in GNOME+Wayland

### Expected behavior

The window should have a reasonable size, the window should be resizeable, and the widgets in the window should be clickable.

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/168301/723ea9de-6db6-4299-aa8a-41187c3c9039)

### Notify maintainers

@edolstra @ftrvxmtrx @sheenobu @timokau @Ma27 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05beta357.19cbff58383a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixos-hardware"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269790
