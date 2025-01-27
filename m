From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_edid-decode_0-unstable-2024-04-02_=E2=86=92_0-u?= =?utf-8?q?nstable-2024-11-19?=
Date: Mon, 27 Jan 2025 18:38:35 +0000
Message-ID: <377374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377374
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

edid-decode

### Upstream version

0-unstable-2024-11-19

### Nixpkgs version

0-unstable-2024-04-02 

### Changelog

_No response_

### Notify maintainers

Bumping the version will notably fix [a bug](https://gitlab.freedesktop.org/drm/misc/kernel/-/issues/55) which breaks DisplayID 2.1 Type 10 timing support. I gave it a try myself, but it requires switching to build with meson rather than a Makefile and I don't have time right now to figure it out.

The 11/19 commit (rev `5332a3b76080e17137db15fd31e2d3949cef5f84`) is the last before `edid-decode` was moved into `v4l-utils`.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@Madouura 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377374
