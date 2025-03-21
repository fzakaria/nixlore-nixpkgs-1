From: "Cynik-CPU" <Cynik-CPU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargo Building Wrong Package
Date: Fri, 21 Mar 2025 03:00:59 +0000
Message-ID: <391726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391726
X-GitHub-Login: Cynik-CPU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

nix-env (Nix) 2.26.3

### Describe the bug

"cargo" the Rust compiler updates into "cargo-3ds" which is a different package.

The reason why I think that this is not an issue on my end is because it's confirmed by the [Nix Package Versions website.](https://lazamar.co.uk/nix-versions/?package=cargo&version=1.83.0&fullName=cargo-1.83.0&keyName=cargo&revision=21808d22b1cda1898b71cf1a1beb524a97add2c4&channel=nixpkgs-unstable#instructions). When you look at the version numbers the latest two are from the same day, with the latest starting with "3ds" instead of "1." like the others.

### Steps to reproduce

Step  1: Install cargo
Step 2: Update cargo

### Expected behaviour

cargo-1.83.0 will change to cargo-3ds-0.1.3 after the update

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - nixpkgs: `/nix/store/bmgmgq4v4x9as2fss82fpv4xbcwgzkvj-nixpkgs/nixpkgs`

### Notify maintainers

@figsoda 
@Mic92
@tjni 
@winterqt 
@zowoq

---

It should just be a matter of removing or replacing the cargo-3ds version, godspeed.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391726
