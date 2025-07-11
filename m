From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildComposerProject: Fails to cross compile
Date: Fri, 11 Jul 2025 21:01:42 +0000
Message-ID: <424426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424426
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

buildComposerProject/buildComposerProject2 fails to cross-compile because it depends on moreutils, which depends on several perlPackages which also fail to cross-compile

```
nix build --impure -L .#pkgsCross.riscv64.moreutils
```

### Steps to reproduce

```
nix build --impure -L .#pkgsCross.riscv64.moreutils
```

### Expected behaviour

Cross-compiles

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7, NixOS, 25.05 (Warbler), 25.05.20250521.cd2812d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/4kbgcrj2lq7xhsii0gsyn401669bfm71-source`

```

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424426
