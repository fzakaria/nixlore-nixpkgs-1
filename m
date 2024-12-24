From: "masklinn" <masklinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libgit2
Date: Tue, 24 Dec 2024 14:32:34 +0000
Message-ID: <367930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367930
X-GitHub-Login: masklinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build gitstatus on darwin (10.14)

Building gitstatus signals
```
these 2 derivations will be built:
  /nix/store/wqc4pnbcyf0q5qhxvfk6bsalhia4w4da-libgit2-1.8.4.drv
  /nix/store/d5y3gjl03852a5h7ry3z9pmk73zxl86d-gitstatus-1.5.5.drv
```
and tries to build libgit2 anew? `nix-shell -p libgit2` fetches prebuilt (?) libgit2.

## Build log

https://gist.github.com/masklinn/335678c70f2ff26aec7fae806021c95f

## Additional context

This occurs trying to build/install zsh-powerlevel10k on darwin.

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/73cnf2k7mji95fcflvay15pdw4skhhk5-source`

## Notify maintainers

@mmlb @Hexa @SuperSandro2000

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367930
