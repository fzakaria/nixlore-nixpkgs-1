From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neocmakelsp: miss dependency cmake
Date: Sat, 07 Jun 2025 18:21:53 +0000
Message-ID: <414811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414811
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

https://github.com/neocmakelsp/neocmakelsp/discussions/167

neocmakelsp depends on cmake.

### Steps to reproduce

Just install neocmakelsp, don't install cmake. then edit a cmake file, you can see completion, hover, ... will not work.

if cmake cannot be found by neocmakelsp, its feature cannot work.
So perhaps it should create a shell wrapper to let neocmakelsp can have a `$PATH` contains cmake.

### Expected behaviour

Can work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.0, NixOS, 25.11 (Xantusia), 25.11pre808478.910796cabe43`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(wzy): `"json-c-0.16, librime-1.8.5"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/vjlm88100jbf6glw52c3czcs8dzfz480-nixos/nixos`



### Notify maintainers

@rewine @multivac61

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414811
