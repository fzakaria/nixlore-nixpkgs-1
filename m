From: "k-soomro" <k-soomro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yaziPlugins.smart-enter and yaziPlugins.smart-paste: collision when attempting to install together
Date: Tue, 27 May 2025 09:46:05 +0000
Message-ID: <411347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411347
X-GitHub-Login: k-soomro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Attempting to install `yaziPlugins.smart-enter` and `yaziPlugins.smart-case` together using home-manager fails with:

```shell
error: collision between `/nix/store/jfiwa0svp86b5lnqgvmwmgpa4mpr468b-smart-enter.yazi-25.2.26-unstable-2025-03-02/main.lua' and `/nix/store/yfxidfawisj03nnym6br361kxs74cp4l-smart-paste.yazi-0-unstable-2025-04-27/main.lua'
```

### Steps to reproduce

Install `yaziPlugins.smart-enter` and `yaziPlugins.smart-case` together home-manager.

### Expected behaviour

Packages should install correctly

### Screenshots

_No response_

### Relevant log output

```console
error: 1 dependencies of derivation '/nix/store/rd0l7fp5qxvs7i7j5wbyijzmsshjpc42-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y83ki81ghz6yr0104g8nax4ka6259icm-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q5naxqy8gv4g3npa17q290z5ca1qjbif-activation-kamran.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d5fshhqnj1s4smra4qb5wykcv9xhx0nj-darwin-system-25.11.a993922.drv' failed to build
```

### Additional context

_No response_

### System metadata

```shell
- system: `"x86_64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.26.2`
 - nixpkgs: `/nix/store/ixvvywbvyf8yx0v3bsdy46v0nyw2dcya-source`
```

### Notify maintainers

@khaneliman 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411347
