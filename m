From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: racket: can't find Racket executable for variant cs
Date: Wed, 29 Jan 2025 15:33:24 +0000
Message-ID: <377763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377763
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Racket errors out when trying to build executables. This was previously reported in #114993 and fixed by #118490. However, the resolving patch was removed in #365194.

### Steps to reproduce

```
touch main.rkt
raco exe main.rkt
```

### Expected behaviour

Should build the executable

### Screenshots

_No response_

### Relevant log output

```console
find-exe: can't find Racket executable for variant cs
  context...:
   /nix/store/3xgflgs4kfpvlnp666xkxwncl9qb4ra2-racket-8.15/share/racket/collects/compiler/embed.rkt:1499:0: create-embedding-executable
   /nix/store/3xgflgs4kfpvlnp666xkxwncl9qb4ra2-racket-8.15/share/racket/pkgs/compiler-lib/compiler/commands/exe.rkt:100:0
   body of "/nix/store/3xgflgs4kfpvlnp666xkxwncl9qb4ra2-racket-8.15/share/racket/pkgs/compiler-lib/compiler/commands/exe.rkt"
   /nix/store/3xgflgs4kfpvlnp666xkxwncl9qb4ra2-racket-8.15/share/racket/collects/raco/raco.rkt:41:0
   body of "/nix/store/3xgflgs4kfpvlnp666xkxwncl9qb4ra2-racket-8.15/share/racket/collects/raco/raco.rkt"
   body of "/nix/store/3xgflgs4kfpvlnp666xkxwncl9qb4ra2-racket-8.15/share/racket/collects/raco/main.rkt"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250121.9e4d519`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/irknf7niks2djxz4csh7sr44wwrs082y-source`

### Notify maintainers

@rc-zb 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/377763
