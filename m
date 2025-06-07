From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_freedv_1.9.9.2_=E2=86=92_2.0.0?=
Date: Sat, 07 Jun 2025 17:54:59 +0000
Message-ID: <414805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414805
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

freedv

### Upstream version

2.0.0

### Nixpkgs version

1.9.9.2

### Changelog

https://github.com/drowe67/freedv-gui/releases/tag/v2.0.0

### Additional context

Upstream has released FreeDV version 2.0.0 which introduces a new RADE mode.

The CMake build files unfortunately try to fetch and build RADE and a patched libopus during the build, which makes packaging challenging. Previous versions allowed building dependencies externally, but this is still marked as a to‐do item in [`CMakeLists.txt`](https://github.com/drowe67/freedv-gui/blob/v2.0.0/CMakeLists.txt#L358).

Correcting this within nixpkgs itself feels unappealing, but perhaps a patch could be provided upstream.

### Notify maintainers

@wegank Do you have an idea on how to best proceed with this?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414805
