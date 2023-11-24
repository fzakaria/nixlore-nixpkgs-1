From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnomeExtensions.pano
Date: Fri, 24 Nov 2023 04:13:40 +0000
Message-ID: <269558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269558
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build gnomeExtensions.pano

### Build log
```
unpacking sources
unpacking source archive /nix/store/aq8g6yjq82lkaf6inl9lz7grrcg770hp-source
source root is source
patching sources
applying patch /nix/store/crjb8yn54pqrk6d1j8gsgn09n0bksy03-pano_at_elhan.io.patch
patching file extension.js
Hunk #1 FAILED at 1.
1 out of 1 hunk FAILED -- saving rejects to file extension.js.rej
```
### Additional context
The problem occurs on both nixos-23.11 and nixos-unstable.

### Notify maintainers
@piousdeer

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62-xanmod1, NixOS, 23.11 (Tapir), 23.11.20231119.e4ad989`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269558
