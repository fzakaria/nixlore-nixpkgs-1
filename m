From: "consistency123" <consistency123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Add Limine as boot option
Date: Sat, 10 Aug 2024 11:19:43 +0000
Message-ID: <333655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333655
X-GitHub-Login: consistency123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

While limine bootloader is available to install as a [standalone package](https://search.nixos.org/packages?show=limine), there is no option to use it instead of grub or systemd boot.
https://wiki.nixos.org/wiki/Bootloader

## Proposal

Create a boot [option](https://search.nixos.org/options?query=limine) for limine and add it's corresponding option to the wiki, so that anyone can switch and use it.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333655
