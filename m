From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Heimdall (by ~grimler)
Date: Tue, 25 Mar 2025 19:41:51 +0000
Message-ID: <393181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393181
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

The package is a fork of Heimdall, which already exists in nixpkgs (https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/misc/heimdall/default.nix, https://github.com/Benjamin-Dobell/Heimdall).

This one has been upgraded more recently and includes patches necessary for proper interaction with many more devices, such as my Samsung Galaxy A52s 5G, which the main package for Heimdall does not support properly (see https://github.com/Benjamin-Dobell/Heimdall/issues/413 which has an open pull request but nothing being merged (https://github.com/Benjamin-Dobell/Heimdall/pull/478) and https://xdaforums.com/t/lineageos-install-on-a52s-5g-using-debian-and-heimdall-without-windows.4688037/).

### Upstream homepage

https://git.sr.ht/~grimler/Heimdall

### Source URL

https://git.sr.ht/~grimler/Heimdall

### License

MIT

### Platforms

x86_64-linux

### Additional context

_No response_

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393181
