From: "emeinhardt" <emeinhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_acl2-minimal_8.5_=E2=86=92_8.6_(+_fix_darwin)?=
Date: Thu, 06 Mar 2025 23:17:37 +0000
Message-ID: <387755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387755
X-GitHub-Login: emeinhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to the template:

Besides a version update, `darwin` was marked as broken in [c6ee5d0
](https://github.com/NixOS/nixpkgs/commit/c6ee5d0b579d798a68cb71a451dfcc80d9ae6ac1). 

I'm not sure _why_ or what the standard procedure is for determining why (looking at Hydra logs? local rebuild?), nor if that flag should only actually apply to the "full" (`certifyBooks`) `acl2` build instead of affecting both `acl2` __and__ `acl2-minimal`.

### Nixpkgs version

- Unstable (25.05)

### Package name

acl2-minimal

### Upstream version

8.6

### Nixpkgs version

8.5

### Changelog

https://www.cs.utexas.edu/~moore/acl2/v8-6/combined-manual/index.html?topic=ACL2____NOTE-8-6

### Notify maintainers

@kini 
@7c6f434c 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/387755
