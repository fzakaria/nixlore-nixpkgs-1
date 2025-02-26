From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: gnat (for aarch64-darwin)
Date: Wed, 26 Feb 2025 06:06:12 +0000
Message-ID: <385174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385174
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

GNAT is currently [only available on x86_64-{linux,darwin}](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/gnat-bootstrap/default.nix#L152). Homebrew currently provides GNAT in binary form from https://github.com/alire-project/GNAT-FSF-builds which provides builds for many more platforms than Nixpkgs currently supports. 

(I’m currently working on a PR for this which I'll submit soon).

### Upstream homepage

https://github.com/alire-project/GNAT-FSF-builds

### Source URL

https://github.com/alire-project/GNAT-FSF-builds

### License

MIT

### Platforms

aarch64-darwin

### Additional context

The lack of an Ada compiler means packages like GHDL also can't be built in Nixpkgs (despite them providing binary releases).

https://github.com/NixOS/nixpkgs/pull/99027 exists but doesn't appear to address these issues, https://github.com/NixOS/nixpkgs/pull/361939 looks like it makes some progress here but it's not clear if it solves the issue.

Pinging current maintainers: @ethindp 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/385174
