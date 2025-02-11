From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: aw-watcher-media-player
Date: Tue, 11 Feb 2025 21:29:13 +0000
Message-ID: <381286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381286
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the package

This is just a custom activitywatch watcher that collects your current track via mpris. 

https://github.com/2e3s/aw-watcher-media-player

### Upstream homepage

https://github.com/2e3s/aw-watcher-media-player

### Source URL

https://github.com/2e3s/aw-watcher-media-player

### License

The Unlicense

### Platforms

x86_64-linux

### Additional context

I've tried to package it myself, but for some reason `pkgconfig` package that was used for it is no longer in nixpkgs.
UPD: i've managed to build it with `[ rustc cargo dbus pkg-config openssl]` packages
UPD2: https://gist.github.com/sophronesis/76400aa8071c29ca58e1282c00a94f1f
seems like it builds, i just don't know how to contribute it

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
GitHub: https://github.com/NixOS/nixpkgs/issues/381286
