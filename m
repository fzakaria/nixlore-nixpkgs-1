From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/btrbk: unsupported restrict-path ssh filter option
Date: Tue, 03 Jun 2025 18:19:03 +0000
Message-ID: <413678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413678
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

[ssh_filter_btrbk(1)](https://digint.ch/btrbk/doc/ssh_filter_btrbk.1.html) has a `--restrict-path` [option](https://github.com/NixOS/nixpkgs/blob/e0c2e8b05569bc4421e59bdc6da082a313069d51/nixos/modules/services/backup/btrbk.nix#L339) (which the module passes via [roles](https://github.com/NixOS/nixpkgs/blob/e0c2e8b05569bc4421e59bdc6da082a313069d51/nixos/modules/services/backup/btrbk.nix#L262-L277)), but is currently unsupported.

### Steps to reproduce

N/A

### Expected behaviour

Ability to set restrict-path, likely as a separate option

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.15.0, NixOS, 25.11 (Xantusia), 25.11.20250531.910796c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/dax78flrvcdir20swzlcm64va09nh5x8-source`


### Notify maintainers

@oxalica, @rhendric

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413678
