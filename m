From: "siflfran" <siflfran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git fails to fetch via curl 8.11.0
Date: Fri, 15 Nov 2024 09:29:43 +0000
Message-ID: <356114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356114
X-GitHub-Login: siflfran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

git fetch via curl 8.11.0 fails with the following error if a .netrc file is present:
```
Fetching origin
fatal: unable to access <github repository url>: .netrc parser error
```
## Steps To Reproduce

Steps to reproduce the behavior:
See https://github.com/curl/curl/issues/15496

## Expected behavior

git updates the repository.

## Screenshots

## Additional context

curl 8.10.1 is not affected by this bug.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 25.05 (Warbler), 25.05.20241114.cea28c8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(…): `"home-manager, nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/…/.nix-defexpr/channels/nixpkgs`
 -
## Notify maintainers

@vcunat

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356114
