From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_pocket-casts_0.9.0_=E2=86=92_0.10.2?=
Date: Sun, 06 Apr 2025 12:52:54 +0000
Message-ID: <396548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396548
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

pocket-casts

### Upstream version

0.10.2

### Nixpkgs version

9.0.0

### Changelog

https://github.com/FelicianoTech/pocket-casts-desktop-app/releases/tag/v0.10.2

### Notify maintainers

@yayayayaka

I took a quick pass at this but it looks like this will need a change in the `postInstall` script with how it copies the icons. They were [moved](https://github.com/FelicianoTech/pocket-casts-desktop-app/pull/110/files#diff-ae91ef28dd6f545f2f294ebe15c402e03197751fd582bdc51c02c9701feb95b3) from the project root to an `img` folder.

I tried updating the script to add `img` to the copy path but the package build fails due to not being able to stat the icons. I think this might be related to when the project moved from Electron Builder to Electron Forge.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396548
