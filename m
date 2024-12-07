From: "legendofa" <legendofa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installation of `reaper` fails
Date: Sat, 07 Dec 2024 18:37:57 +0000
Message-ID: <362900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362900
X-GitHub-Login: legendofa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Reaper cannot be installed from the `unstable` and `24.11` channel (both do not work).

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix-env -iA nixos-unstable.reaper`, `nix-env -iA nixos.reaper` or another installation method

## Expected behavior

Reaper installs without problems.

## Logs
```
warning: name collision in input Nix expressions, skipping '/nix/store/rwhmcsxik8q191mbbhzhgbz5xxygbg62-nixos-24.11/nixos'
warning: name collision in input Nix expressions, skipping '/nix/store/jv3b92r9za2w52aajwdh1rr2sbcygnsa-nixos-unstable/nixos-unstable'
installing 'reaper-7.24'
error: this derivation has bad 'meta.outputsToInstall'
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 24.11 (Vicuna), 24.11.710486.4dc2fc4e62db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - channels(username): `"nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

@ilian
@orivej
@uniquepointer
@viraptor

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362900
