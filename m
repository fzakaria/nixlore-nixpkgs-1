From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixosTests.systemd-boot.memtest86: only run when `memtest86plus` is available
Date: Mon, 19 Aug 2024 14:11:16 +0000
Message-ID: <335825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335825
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Made `nixosTests.systemd-boot.memtest86` conditional on `system`, resolving an [evaluation error] which seems to be currently blocking the `nixos-unstable` channel.

[evaluation error]: https://gist.github.com/nbraud/8820dda48156922f998bba987eb229c6

## Things done

- Built on platform(s)
  - [x] aarch64-linux
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) `systemd-boot.memtest86`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/335825
base-commit: 54df89b8add15e318bd231fb51f5ec13ce69c341
