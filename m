From: "TheOddler" <TheOddler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_DeaDBeeF_1.9.6_=E2=86=92_1.9.6_with_Medialib?=
Date: Tue, 04 Mar 2025 23:02:19 +0000
Message-ID: <387130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387130
X-GitHub-Login: TheOddler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Package name

DeaDBeeF

### Upstream version

1.9.6 (With Medialib enabled)

### Nixpkgs version

1.9.6 (Without Medialib enabled)

### Changelog

_No response_

### Notify maintainers

@abbradar

I found that there's a Medialib plugin that isn't enabled by default: https://github.com/DeaDBeeF-Player/deadbeef/blob/afff705b2f4b05813ebcc54e343e7e20e79a6082/plugins/medialib/Makefile.am

Looks like you can enable it by setting some flag `HAVE_MEDIALIB`, though I'm not sure how this works or is possible in Nix.

On a sidenote, in the current nix source there's a comment about removing something after v1.9.5, so count this as a reminder: https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/applications/audio/deadbeef/default.nix#L182

Thank you!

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
GitHub: https://github.com/NixOS/nixpkgs/issues/387130
