From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: citrix-workspace
Date: Thu, 29 Feb 2024 20:29:36 +0000
Message-ID: <292403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292403
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Check out current unstable: `git checkout 9099616b9330`
1. build *citrix-workspace*: `NIXPKGS_ALLOW_UNFREE=1 nix-build -A citrix_workspace`



### Build log

https://gist.github.com/l0b0/794ce9577e9925c6cd30d577ce9d7566

### Additional details

This also affects citrix_workspace_23_09_0 and citrix_workspace_23_07_0.

### Notify maintainers

@michaeladler

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 24.05 (Uakari), 24.05pre588267.73de017ef2d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292403
