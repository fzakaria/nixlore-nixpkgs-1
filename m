From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: yandex-music
Date: Wed, 23 Apr 2025 18:58:45 +0000
Message-ID: <401199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401199
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

No unusual action was taken.

Package was included in environment.systemPackages as pkgs.yandex-music

### Relevant log output
```console
error: hash mismatch in fixed-output derivation '/nix/store/8vkm5hn1xxnbbqv2bf0187v18mx8950f-source.drv':
         specified: sha256-xn/9LjRLm6CNLrnrLiYr9deeo09iRMEKCRFuM3SELjw=
            got:    sha256-g6CGk3wdv1IS54OT5wH4VS41XYUdKHXnUaStTsLgEc4=
<.....>
error: 1 dependencies of derivation '/nix/store/wv1p4dbvsr3qi71r13asanb3jbivjjah-yandex-music-5.50.0.drv' failed to build
```
### Additional context

A bit like #357707
**Reopened as issue persists through upgrades and therefore is likely still present upstream**

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.11 (Xantusia), 25.11.20250518.292fa7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/wkjmkjrfr9ik1blw8zmv9g5xjl412py8-source`

### Notify maintainers

@ein-shved

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401199
