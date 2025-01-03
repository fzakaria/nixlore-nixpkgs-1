From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sysdig: extend supported architecture list to support aarch64-linux
Date: Fri, 03 Jan 2025 22:39:46 +0000
Message-ID: <370737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370737
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Upstream sysdig supports arm64/aarch64, in addition to x86_64.

The list of platforms in the packaging should be updated accordingly.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Attempt to install sysdig on an aarch64-linux host.
2. Observe this to fail.
3. Reattempt with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`
4. Observe this to succeed.

## Metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.11.0-9-generic, Ubuntu, 24.10 (Oracular Oriole), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/p171b66grkl59wsxsf5v06q9kkllajxf-source`

## Notify maintainers

@raskin

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370737
