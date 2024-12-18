From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hyprlandPlugins.hypr-dynamic-cursors
Date: Wed, 18 Dec 2024 14:46:59 +0000
Message-ID: <366182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366182
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *hyprlandPlugins.hypr-dynamic-cursors*

## Build log

Build Log
```console
error: builder for '/nix/store/k0mg7dy1n7x3sy2mckrbax55hbhy9cpl-hypr-dynamic-cursors-0-unstable-2024-11-19.drv' failed with exit code 2;
       last 25 log lines:
       >                  from ./src/mode/ModeRotate.cpp:1:
       > /nix/store/3k3jkg26hd7nzisrhjb6xdczs8hg6ap8-hyprlang-0.6.0-dev/include/hyprlang.hpp:11:10: fatal error: print: No such file or directory
       >    11 | #include <print>
       >       |          ^~~~~~~
       > compilation terminated.
       > In file included from ./src/mode/../config/config.hpp:3,
       >                  from ./src/mode/ModeStretch.cpp:3:
       > /nix/store/3k3jkg26hd7nzisrhjb6xdczs8hg6ap8-hyprlang-0.6.0-dev/include/hyprlang.hpp:11:10: fatal error: print: No such file or directory
       >    11 | #include <print>
       >       |          ^~~~~~~
       > compilation terminated.
       > In file included from ./src/mode/../config/config.hpp:3,
       >                  from ./src/mode/ModeTilt.cpp:3:
       > /nix/store/3k3jkg26hd7nzisrhjb6xdczs8hg6ap8-hyprlang-0.6.0-dev/include/hyprlang.hpp:11:10: fatal error: print: No such file or directory
       >    11 | #include <print>
       >       |          ^~~~~~~
       > compilation terminated.
       > In file included from /nix/store/a9pkffqx2hp3falyz61g82vfnjd8z29a-hyprland-0.45.2-dev/include/hyprland/src/plugins/PluginAPI.hpp:32,
       >                  from ./src/other/../globals.hpp:3,
       >                  from ./src/other/Shake.cpp:1:
       > /nix/store/3k3jkg26hd7nzisrhjb6xdczs8hg6ap8-hyprlang-0.6.0-dev/include/hyprlang.hpp:11:10: fatal error: print: No such file or directory
       >    11 | #include <print>
       >       |          ^~~~~~~
       > compilation terminated.
       > make: *** [Makefile:8: dynamic-cursors.so] Error 1
       For full logs, run 'nix log /nix/store/k0mg7dy1n7x3sy2mckrbax55hbhy9cpl-hypr-dynamic-cursors-0-unstable-2024-11-19.drv'.
```
## Additional context

## Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.4, NixOS, 25.05 (Warbler), 25.05.20241213.3566ab7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/22r7q7s9552gn1vpjigkbhfgcvhsrz68-source`

## Notify maintainers
@fufexan @JohnRTitor

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366182
