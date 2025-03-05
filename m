From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stunner: init at 0.0.8
Date: Wed, 05 Mar 2025 12:33:11 +0000
Message-ID: <387280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387280
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Things done
```
λ ./result/bin/stunner
================= STUN Results =================
+----------------------------+-------+------------+---------+
|        STUN SERVER         | PORT  |     IP     | MAPPING |
+----------------------------+-------+------------+---------+
| derpXXX.tailscale.com:3478 | 57531 | XX.X.X.XXX | None    |
| derpXXX.tailscale.com:3478 | 57531 | XX.X.X.XXX | None    |
+----------------------------+-------+------------+---------+
================= NAT Type Detection =================
+--------+------------------------------+-----------+--------------------------------+-------------------------+
| RESULT |           NAT TYPE           | EASY/HARD |             DETAIL             | DIRECT CONNECTIONS WITH |
+--------+------------------------------+-----------+--------------------------------+-------------------------+
| Final  | Endpoint-Independent Mapping | Easy      | Reuses the same public port    | No NAT, Easy NAT        |
|        |                              |           | for all remote connections,    |                         |
|        |                              |           | enabling inbound hole punching |                         |
|        |                              |           | from any peer once an outbound |                         |
|        |                              |           | packet is sent.                |                         |
+--------+------------------------------+-----------+--------------------------------+-------------------------+
```
- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/387280
base-commit: df2d3546ae26f7a6e3e578fcdbff7fa8dd7d35c1
