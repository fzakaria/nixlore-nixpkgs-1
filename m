From: "kiliankoe" <kiliankoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: dedup
Date: Wed, 26 Feb 2025 11:42:08 +0000
Message-ID: <385229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385229
X-GitHub-Login: kiliankoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

> A macOS utility to replace duplicate file data with a copy-on-write clone.

> dedup finds files with identical content using the provided file arguments. Duplicates are replaced with a clone of another (using [clonefile(2)](https://www.unix.com/man-page/mojave/2/clonefile/)). If no file is specified, the current directory is used.
> 
> Cloned file share data blocks with the file they were cloned from, saving space on disk. Unlike a hardlinked file, any future modification to either the clone or the original file will be remain private to that file (copy-on-write).

### Upstream homepage

https://github.com/ttkb-oss/dedup

### Source URL

https://github.com/ttkb-oss/dedup

### License

unfree

### Platforms

aarch64-darwin

### Additional context

Possible naming conflict with `nixpkgs#dedup`? 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/385229
