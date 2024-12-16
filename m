From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: incus 6.8: CSM boot broken
Date: Mon, 16 Dec 2024 20:58:23 +0000
Message-ID: <365696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365696
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When launching a CSM vm with incus 6.8 an error occurs
```
Error: Couldn't find one of the required UEFI firmware files: []
Try `incus info --show-log csm` for more info
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Enable incus
2. `incus init csm --vm --empty -c security.csm=true -c security.secureboot=false`
3. `incus start csm`

## Expected behavior

Starts correctly

## Screenshots

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.64, NixOS, 25.05 (Warbler), 25.05.20241216.ffc4f78`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/etc/nix/path/nixpkgs`

## Notify maintainers

@NixOS/lxc

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365696
