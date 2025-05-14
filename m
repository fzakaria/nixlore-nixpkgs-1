From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_f2_2.0.3_=E2=86=92_2.1.0?=
Date: Wed, 14 May 2025 23:43:17 +0000
Message-ID: <407201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407201
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

f2

### Upstream version

2.1.0

### Nixpkgs version

2.0.3

### Changelog

https://github.com/ayoisaiah/f2/releases/tag/v2.1.0

### Additional context

Tried updating myself and encountered the following error:

```
go: github.com/golangci/golangci-lint: no required module provides package github.com/golangci/golangci-lint; to add it:
        go get github.com/golangci/golangci-lint
error: build of '/nix/store/73fay33f5m11d3ghwm0wvxdwkk3042xp-f2-2.1.0-go-modules.drv' failed: builder for '/nix/store/73fay33f5m11d3ghwm0wvxdwkk3042xp-f2-2.1.0-go-modules.drv' failed with exit code 1
```

Created [my own fork](https://github.com/nadir-ishiguro/f2/commit/d2ab372ed6b8bcc0c7d31bf534330caafc20a8c6) and simply did a `go get github.com/golangci/golangci-lint` and used that successfully with an updated derivation.

I'm just not sure if that's the right step, as it seems a bit weird to me - a non developer unfamiliar with go - to add a linter to a package's dependencies. I asked upstream about that but thought I'd open an issue here as the solution might be obvious to the nixpkgs maintainer.

### Notify maintainers


@zendo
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
GitHub: https://github.com/NixOS/nixpkgs/issues/407201
