From: "joeljosephreji" <joeljosephreji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: nodejs_lts
Date: Thu, 27 Feb 2025 09:14:23 +0000
Message-ID: <385508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385508
X-GitHub-Login: joeljosephreji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

Event-driven I/O framework for the V8 JavaScript engine

### Upstream homepage

https://nodejs.org/

### Source URL

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/web/nodejs/v22.nix#L11

### License

https://spdx.org/licenses/MIT.html

### Platforms

x86_64-linux

### Additional context

My intention of raising this package request is so that there would exist an option for users to have a way to keep the nodejs installed in their local machine to be at the latest LTS version without having to change the version numbers manually. The intention is to have a package similar to the `nodejs-slim` package but also containing the other binaries present in the usual standard `nodejs_version` packages.

Regarding the architecture, this should have all the architectures listed in the `nodejs_22` package currently. I only had the option of selecting x86_64-linux from the dropdown and that's why I only included that.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/385508
