From: "R1kaB3rN" <R1kaB3rN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_pyzstd_0.16.2_=E2=86=92_0.17.0?=
Date: Sun, 11 May 2025 19:19:09 +0000
Message-ID: <406246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406246
X-GitHub-Login: R1kaB3rN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

pyzstd

### Upstream version

0.17.0

### Nixpkgs version

0.16.2

### Changelog

https://github.com/Rogdham/pyzstd/compare/0.16.2...0.17.0

### Additional context

The new version addresses a potential memory leak, and updates the statically linked libzstd to 1.5.7.

Also, similar to tomli, zstd will be a new addition to the Python standard library in 3.14 with pyzstd as the basis implementation 🥳 . If interested in the details, please see [PEP 784](https://peps.python.org/pep-0784/).

### Notify maintainers

@MattSturgeon @pitkling @poperigby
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
GitHub: https://github.com/NixOS/nixpkgs/issues/406246
