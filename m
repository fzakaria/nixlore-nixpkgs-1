From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_linux-pam_1.6.1_=E2=86=92_1.7.1?=
Date: Thu, 03 Jul 2025 19:05:24 +0000
Message-ID: <422179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422179
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

linux-pam

### Upstream version

1.7.1

### Nixpkgs version

1.6.1

### Changelog

https://github.com/linux-pam/linux-pam/releases/tag/v1.7.1

### Additional context

Heya, so I yesterday saw a video from Low Level about the CVE-2025-6018 and 6019 vulnerabilities that deal with the PAM stuff. Checking for the database in the unstable channel for the unstable branch, I saw it was outdated from the 1.6.1, followed by 1.7.0 and 1.7.1. My only concern are the fixes the latest brings such as a fix for another exploit CVE-2025-6020. That's all, thanks

### Notify maintainers



--- In the page the package says it has no maintainers.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/422179
