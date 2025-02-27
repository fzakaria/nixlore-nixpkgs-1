From: "hab25" <hab25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: powershell LTS
Date: Thu, 27 Feb 2025 14:56:16 +0000
Message-ID: <385567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385567
X-GitHub-Login: hab25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

> PowerShell is a cross-platform task automation solution made up of a command-line shell, a scripting language, and a configuration management framework. PowerShell runs on Windows, Linux, and macOS.

### Upstream homepage

https://learn.microsoft.com/en-us/powershell/

### Source URL

https://github.com/PowerShell/PowerShell

### License

MIT

### Platforms

x86_64-linux, x86_64-darwin, aarch64-darwin, Exotic

### Additional context

- a non-LTS version is already packaged and is maintained by @wegank, see https://github.com/NixOS/nixpkgs/blob/baca9f36e91419e4511fd21e4f34be4c8a83b61b/pkgs/by-name/po/powershell/package.nix
- "Exotic" is aarch32-linux; see
https://learn.microsoft.com/en-us/powershell/scripting/install/powershell-on-arm?view=powershell-7.5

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
GitHub: https://github.com/NixOS/nixpkgs/issues/385567
