From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Protonup-qt: Cannot mix incompatible Qt library (6.8.2) with this library (6.8.1)
Date: Fri, 04 Apr 2025 12:03:57 +0000
Message-ID: <396011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396011
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Trying to launch and getting following error:
```
$ protonup-qt 
ProtonUp-Qt 2.11.1 by DavidoTek. Build Info: Official AppImage by DavidoTek.
Python 3.10.4 (main, Apr  2 2022, 09:04:19) [GCC 11.2.0], PySide 6.8.1
Platform: 0;38;2;126;186;228 https://github.com/NixOS/nixpkgs/issues Linux-6.12.21-x86_64-with-glibc2.40
Cannot mix incompatible Qt library (6.8.2) with this library (6.8.1)
```

### Steps to reproduce

1. Install package systemwide
2. Run it

### Expected behaviour

Opened protonup window

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I know, there is also an other [error](https://github.com/NixOS/nixpkgs/issues/316005) with this package, but this is different

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05.20250331.77b584d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/w7ncjpwxd9hj1bjqi3wj0h1mp2d5pj86-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396011
