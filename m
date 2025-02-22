From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: xpra-html5
Date: Sat, 22 Feb 2025 23:42:23 +0000
Message-ID: <384368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384368
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

xpra-html5 is an HTML5 client for Xpra, which allows viewing X windows in a browser.

It used to be part of xpra (and therefore was part of the existing xpra package), but was split out into a separate repo in 2021.

### Upstream homepage

https://github.com/Xpra-org/xpra-html5

### Source URL

https://github.com/Xpra-org/xpra-html5

### License

MPLv2

### Platforms

x86_64-linux, aarch64-linux

### Additional context

It likely should be packaged as simply an addition to the existing xpra package, since xpra is hardcoded to load the HTML5 client out of xpra's own prefix, and they are the same project, just in separate repos.  I get the impression the xpra protocol is somewhat unstable, too, which further suggests they should be bundled together into one package.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/384368
