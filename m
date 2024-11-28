From: "blinry" <blinry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyxel: No module named 'pyxel.cli'
Date: Thu, 28 Nov 2024 12:28:17 +0000
Message-ID: <359836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359836
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When building pyxel on the current master (cee3b715318cc3d748862b0736718ac69f73db53), and running the resulting binary, I get the following error:
```
Traceback (most recent call last):
  File "/nix/store/835662msvvs4am7ndqpv0y5zf3nmpqyz-pyxel-2.1.6/bin/.pyxel-wrapped", line 6, in <module>
    from pyxel.cli import cli
ModuleNotFoundError: No module named 'pyxel.cli'
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix run nixpkgs#pyxel`

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 25.05 (Warbler), 25.05.20241125.4633a7c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/frfyxcpzsdasdin76x83krbhpgkis8b0-source`

## Notify maintainers

@TomaSajt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359836
