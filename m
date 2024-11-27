From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pixman (`armv7l` cross)
Date: Wed, 27 Nov 2024 16:46:09 +0000
Message-ID: <359616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359616
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

`nix build nixpkgs#pkgsCross.armv7l-hf-multiplatform.pixman`

## Build log

[Build log](https://gist.github.com/Majiir/ff20b4e6a340e0e27f3be277282eb0cb)

## Additional context

- :red_circle: **Bisected the issue to https://github.com/NixOS/nixpkgs/pull/332582.**

- These builds succeed:

    `nix build nixpkgs#pixman`
    `nix build nixpkgs#pkgsCross.aarch64-multiplatform.pixman`

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.05 (Uakari), 24.05.20241104.d063c1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
```
but tested with latest `master` at 6490fd94d60c5d666efb35bc1f022e7dfa379090.

## Notify maintainers

@trofi

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359616
