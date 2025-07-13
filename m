From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_bcompare_4.4.7.28397_=E2=86=92_5.1.0.31016?=
Date: Sun, 13 Jul 2025 08:28:31 +0000
Message-ID: <424769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424769
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.05 and 25.11

### Package name

bcompare

### Upstream version

5.1.0.31016

### Nixpkgs version

4.4.7.28397

### Changelog

summary for major update: https://www.scootersoftware.com/download/v5whatsnew
general changelog: https://www.scootersoftware.com/download/v5changelog

### Additional context

this is major major update and package it wont build with just version change
btw, there is [almost buildable package for 5 beta](https://github.com/erahhal/nixcfg/blob/main/pkgs/bcompare-beta/default.nix), I added `rm $out/lib/beyondcompare/ext/bcompare_ext_kde6.amd64.so` line and it builds current latest version of this package

also, maybe we need to make separate package for 5th version?

### Notify maintainers

@ktor
@arkivm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424769
