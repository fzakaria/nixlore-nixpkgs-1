From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: apio-udev-rules
Date: Wed, 05 Mar 2025 23:48:54 +0000
Message-ID: <387440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387440
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

Per https://github.com/FPGAwars/apio/issues/534, `apio`'s built-in method of adding udev rules for FPGA devices won't work. 2 approaches were considered:

1. Bundle / inline udev rules into a NixOS program that includes `apio`.
2. Create a separate package for udev rules.

We're going with the latter approach because it doesn't preclude adding a NixOS program later on, but also allows the user to `nix run apio` when desired.

The udev rules files will be sourced from the original repo, based on the currently published version of `apio`. Future versions are expected to use a different build approach (PyInstaller), but this package should function independently of those changes.

### Upstream homepage

https://github.com/FPGAwars/apio/wiki

### Source URL

https://github.com/FPGAwars/apio/

### License

GNU General Public License v2.0

### Platforms

x86_64-linux

### Additional context

This package is a set of udev rules intended only for use in NixOS.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:


Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387440
