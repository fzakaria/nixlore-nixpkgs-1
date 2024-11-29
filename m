From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jprofiler
Date: Fri, 29 Nov 2024 20:27:23 +0000
Message-ID: <360220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360220
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build jprofiler on b9816a9ba61e67ec79692b761f37b19530fdad51

## Build log

Build Log
```
header-product-jprofiler> trying https://www.ej-technologies.com/assets/content/header-product-jprofiler@2x-24bc4d84bd2a4eb641a5c8531758ff7c.png
header-product-jprofiler>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
header-product-jprofiler>                                  Dload  Upload   Total   Spent    Left  Speed
header-product-jprofiler>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
header-product-jprofiler> curl: (22) The requested URL returned error: 404
header-product-jprofiler> error: cannot download header-product-jprofiler-2x-24bc4d84bd2a4eb641a5c8531758ff7c.png from any mirror
error: builder for '/nix/store/qlz873mn3g6vc8k30gw4wxfqkarl0vpn-header-product-jprofiler-2x-24bc4d84bd2a4eb641a5c8531758ff7c.png.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://www.ej-technologies.com/assets/content/header-product-jprofiler@2x-24bc4d84bd2a4eb641a5c8531758ff7c.png
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download header-product-jprofiler-2x-24bc4d84bd2a4eb641a5c8531758ff7c.png from any mirror
       For full logs, run 'nix log /nix/store/qlz873mn3g6vc8k30gw4wxfqkarl0vpn-header-product-jprofiler-2x-24bc4d84bd2a4eb641a5c8531758ff7c.png.drv'.
error: 1 dependencies of derivation '/nix/store/9sgd2kiqavjz57yn7bzp354r0nc6ariv-jprofiler-13.0.6.drv' failed to build
```
## Additional context

## Metadata

> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.10, NixOS, 25.05 (Warbler), 25.05.20241128.251e822`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/6adv0yxjghqny1ip70j1piib30fkqldg-source`

## Notify maintainers

@catap

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360220
