From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zls: package older versions
Date: Mon, 24 Mar 2025 22:30:14 +0000
Message-ID: <392896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392896
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

ZLS, the Zig language server, has releases to match the Zig compiler. While older versions of Zig are packaged in Nixpkgs (versions 0.11, 0.12, and 0.13, along with the current version, 0.14), only the latest release of ZLS, 0.14, is packaged.

### Upstream homepage

https://zigtools.org/zls/install/

### Source URL

https://github.com/zigtools/zls

### License

MIT

### Platforms

x86_64-linux

### Additional context

My idea is either to package ZLS similar to Zig (ie. zls_0_11, zls_0_12, etc.) or to package ZLS as some part of a greater package set that also includes Zig (ie. zig0_11Pkgs.zig and zig0_11Pkgs.zls, etc.). The idea is simply to have a matching version of ZLS for every packaged version of Zig.

I am unsure if this should be a new package request, since current ZLS is already packaged, but I felt it was more fitting than any other preset.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/392896
