From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: atop (cross)
Date: Fri, 29 Nov 2024 02:12:51 +0000
Message-ID: <360024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360024
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

`nix build nixpkgs#pkgsCross.aarch64-multiplatform.atop` or `nix build nixpkgs#pkgsCross.armv7l-hf-multiplatform.atop`

## Build log

[Build log](https://gist.github.com/Majiir/2557ca750adc7131be0df255de5c3cb0)

## Additional context

Bisected the breakage to https://github.com/NixOS/nixpkgs/pull/325704. I haven't bisected upstream yet.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.05 (Uakari), 24.05.20241104.d063c1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`

## Notify maintainers

@7c6f434c @therishidesai

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360024
