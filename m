From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `pkgsi686Linux.haskellPackages.hackage-security`
Date: Wed, 08 Jan 2025 14:02:18 +0000
Message-ID: <372146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372146
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Make sure that you have a local clone of the Nixpkgs repo.

2. Change directory into your clone of the Nixpkgs repo by running this command:

    ```
    cd <path-to-nixpkgs-repo>
    ```
3. Try to build `pkgsi686Linux.haskellPackages.hackage-security` by running this command:

    ```
    nix-build -A pkgsi686Linux.haskellPackages.hackage-security
    ```
## Build log

The build log is too long for me to paste in a GitHub comment, so [I uploaded it as a gist](https://gist.github.com/Jayman2000/c1ba96dede71c8ff14c3ebd9f0261f1f).

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 24.11 (Vicuna), 24.11.712512.3f0a8ac25fb6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

- @sternenseemann
- @maralorn

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372146
