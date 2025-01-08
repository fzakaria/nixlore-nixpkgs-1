From: "lylythechosenone" <lylythechosenone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: moderngl is "not supported" and "broken" on darwin, but builds fine
Date: Wed, 08 Jan 2025 04:53:24 +0000
Message-ID: <372030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372030
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
`moderngl` (in this case, a dependency of `manim`) is marked as both unsupported and broken on darwin. However, it seems to build fine.

## Steps To Reproduce

Steps to reproduce the behavior:
`nix build nixpkgs#python3Packages.moderngl`—observe failure
`NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 NIXPKGS_ALLOW_BROKEN=1 nix build —impure nixpkgs#python3Packages.moderngl`—observe success

## Expected behavior
Build succeeds without environment variable

## Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/v7xk0k2i7hpimrp6cgs1rh8iijdffb54-source`
 ```

## Notify maintainers
@c0deaddict 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372030
