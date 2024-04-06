From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: diffutils-3.10 armv6l-linux linux on qemu
Date: Sat, 06 Apr 2024 09:11:27 +0000
Message-ID: <302050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302050
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build github:NixOS/nixpkgs/3541c7628de9414f999ced044c95a284584f4ec1#legacyPackages.armv6l-linux.diffutils`

### Build log

[f2xh157azy08gwdzz5c46l0jqhqvvv0d-diffutils-3.10.drv.txt](https://github.com/NixOS/nixpkgs/files/14892947/f2xh157azy08gwdzz5c46l0jqhqvvv0d-diffutils-3.10.drv.txt)

```

============================================================================
Testsuite summary for GNU diffutils 3.10
============================================================================
# TOTAL: 215
# PASS:  175
# SKIP:  37
# XFAIL: 0
# FAIL:  3
# XPASS: 0
# ERROR: 0
============================================================================
See gnulib-tests/test-suite.log
Please report to bug-diffutils@gnu.org
```

### Additional context

Possibly related?

* https://github.com/NixOS/nixpkgs/issues/300550
* https://github.com/NixOS/nixpkgs/pull/300571

### Notify maintainers


@dasJ
@alyssais

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.11, NixOS, 24.05 (Uakari), 24.05.20240329.d8fe5e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/cb1gs888vfqxawvc65q1dk6jzbayh3wz-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302050
