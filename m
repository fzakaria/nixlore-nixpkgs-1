From: "vfosnar" <vfosnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: openmaptiles-tools
Date: Wed, 19 Feb 2025 15:09:52 +0000
Message-ID: <383405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383405
X-GitHub-Login: vfosnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

Python tools used by the OpenMapTiles project, but can be used outside of it.

### Upstream homepage

https://github.com/openmaptiles/openmaptiles-tools

### Source URL

https://github.com/openmaptiles/openmaptiles-tools

### License

MIT

### Platforms

_No response_

### Additional context

It's a pretty niche project. I need it to build my own fork of OpenMapTiles.

I tried to package it myself using nixos packaged dependencies and multiple python-to-nix project but failed to do so.

With nixpkgs deps it fails because nixpkgs ships different versions + betterproto fails to build on unstable. With poetry it fails on stuff I don't understand.

I know this doesn't sound helpful, but I'd appreciate any help with getting this to work, even without packaging to nixpkgs, but that would be the best outcome.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/383405
