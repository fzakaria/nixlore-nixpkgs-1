From: "gustavo-grieco" <gustavo-grieco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc: Unclear how to enable numa support
Date: Fri, 06 Jun 2025 17:48:48 +0000
Message-ID: <414559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414559
X-GitHub-Login: gustavo-grieco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

It seems to be impossible to enable [numa support](https://downloads.haskell.org/ghc/latest/docs/users_guide/runtime_control.html#rts-flag-numa) in ghc. All the binaries compiled with it will not support it: `--numa: This GHC build was compiled without NUMA support.`. 

### Steps to reproduce

1. Compile anything with ghc
2. Run the binary with the arguments:  `+RTS --numa`.

It will answer: `--numa: This GHC build was compiled without NUMA support.`

### Expected behaviour

It should allow numa support in the hardware that supports it

### Screenshots

NA

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0-1014-azure, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.0`
 - nixpkgs: `/nix/store/wwky6rfydvg8n4jpw4psh6x0wrd6c3qk-source`
 ```

### Notify maintainers

@NixOS/haskell 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414559
