From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openshot-qt
Date: Wed, 10 Jul 2024 23:18:03 +0000
Message-ID: <326210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326210
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *openshot-qt* on nixos-unstable (655a58a72a6601292512670343087c2d75d859c1)

### Build log
```
error: sip-4.19.25 not supported for interpreter python3.12
```
### Additional context

Recently the default python was changed from 3.11 to 3.12, reverting to 3.11 works. Additionally on 3.11 sip can be upgraded from `sip4` to `sip` (version 6) and it builds and runs, but using sip 6 with python 3.12 will result in a segfault.

### Notify maintainers

@AndersonTorres

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240710.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/3k6sqgkjs7zhy5ysl6g9x12x1w1ky4yy-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326210
