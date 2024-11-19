From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.pymc
Date: Tue, 19 Nov 2024 19:26:16 +0000
Message-ID: <357367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357367
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build .#python311Packages.pymc`, where `.` contains the current nixpkgs master.

## Build log

Build Log
```
evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information
error: hash mismatch in fixed-output derivation '/nix/store/vzffyjp0wx52j0dm6pa9x8ix9azmn21i-source.drv':
         specified: sha256-+PbxYmyo9S85atl6B+DB+ZSW9HLN/2fAPwALn719TjM=
            got:    sha256-JA5xBoqNC6F97Obs+0ig/ALw1rkUVX7A0bStKHS+uv4=
error: 1 dependencies of derivation '/nix/store/3808bpn04dp5hpxlny3gna3imhhww8jm-python3.11-pymc-5.18.2.drv' failed to build
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 24.11 (Vicuna), 24.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/1b3nl1m5dgb1866c6nvwvwk2i5kjs27z-source`

## Notify maintainers

@nidabdella, @ferrine

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357367
