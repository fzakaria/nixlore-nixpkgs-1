From: "Petrusion" <Petrusion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: proton-ge
Date: Thu, 13 Mar 2025 21:39:00 +0000
Message-ID: <389657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389657
X-GitHub-Login: Petrusion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

[Proton-GE](https://github.com/GloriousEggroll/proton-ge-custom) is [GloriousEggroll](https://github.com/GloriousEggroll)'s fork of [proton](https://github.com/ValveSoftware/Proton) with bleeding-edge versions of wine and proton. It also contains many patches for wine, proton, and various games.

### Upstream homepage

https://github.com/GloriousEggroll/proton-ge-custom

### Source URL

https://github.com/GloriousEggroll/proton-ge-custom

### License

bsd-3

### Platforms

x86_64-linux

### Additional context

Proton-GE already exists in nix packages as `proton-ge-bin`, however there is no Proton-GE package which is built from source (which is what `proton-ge` would be)

Having access to a version of this package which is built from source would allow people to:

- add their own custom patches for wine, proton, or games
- compile it locally using custom C flags such as `-march`/`-mtune`, which can be very useful for such performance sensitive applications

I'm tagging @sofiedotcafe because in the past she has [expressed interest](https://github.com/NixOS/nixpkgs/pull/296009#issuecomment-2002487164) in writing the built-from-source package for Proton-GE. 
_(note: this is meant with all due respect, I don't want to demand anything of anyone)_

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
GitHub: https://github.com/NixOS/nixpkgs/issues/389657
