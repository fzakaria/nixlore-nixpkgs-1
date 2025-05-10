From: "NotAFile" <NotAFile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: forgejo 10.x (for upgrading from gitea)
Date: Sat, 10 May 2025 18:47:40 +0000
Message-ID: <405960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405960
X-GitHub-Login: NotAFile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Package name

forgejo

### Upstream version

11.x

### Nixpkgs version

11.x

### Changelog

_No response_

### Additional context

Sorry for the confusing template use, but this is the closest one, here's the background:

Forgejo no longer supports migrating from gitea after 11.x. Their [migration guide](https://forgejo.org/docs/latest/admin/gitea-migration/) states that you can migrate from 0.22 (the version in nixos 24.11) by installing forgejo 10.x, then upgrading to 11.x. However as 10.x is not packaged, this requires hacks to temporarily override the version that most users (including me) wouldn't be able to easily figure out on their own.

It would be really nice to have 10.x temporarily included in nixos 23.11 just like the 7.x LTS is, perhaps marked as insecure, to enable people to migrate before migration becomes impossible with gitea 0.23.

I tried having a go at adding it myself but I'm not good enough at nix to understand what's going on

### Notify maintainers

@emilylange @urandom2 @bendlas @adamcstephens @nycodeghg @pyrox0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405960
