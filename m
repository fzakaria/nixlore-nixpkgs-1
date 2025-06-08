From: "bitscoper" <bitscoper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: logdy
Date: Sun, 08 Jun 2025 05:36:45 +0000
Message-ID: <414923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414923
X-GitHub-Login: bitscoper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
nix-shell -p logdy
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
these 3 derivations will be built:
  /nix/store/p156p079vhnlvfxjyycvrpq172qkc2qh-source.drv
  /nix/store/9k69j32acykqdqbk5bnkdv2cnlifawss-logdy-0.17.0-go-modules.drv
  /nix/store/zr9db7znq2kaqqh9as8s8nprzq22hi51-logdy-0.17.0.drv
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux
copying path '/nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/p156p079vhnlvfxjyycvrpq172qkc2qh-source.drv'...

trying https://github.com/logdyhq/logdy-core/archive/refs/tags/v0.17.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 6910k    0 6910k    0     0  1724k      0 --:--:--  0:00:04 --:--:-- 2383k
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/p156p079vhnlvfxjyycvrpq172qkc2qh-source.drv':
         specified: sha256-779ZO9WhE3IKbHJLchCfrIepMH+GOrlQJALLpoNZvbc=
            got:    sha256-hhmzTJn136J8DZ719WSu8tafRp8s4MBj6vDVWYTfFyc=
error: 1 dependencies of derivation '/nix/store/zr9db7znq2kaqqh9as8s8nprzq22hi51-logdy-0.17.0.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - System: `"x86_64-linux"`
 - Host OS: `Linux 6.14.7-zen1, NixOS, 25.11 (Xantusia), 25.11pre807377.96ec055edbe5`
 - Multi-User?: `yes`
 - Sandbox: `yes`
 - Version: `nix-env (Nix) 2.28.3`
 - Channels (root): `"android-nixpkgs, nixos"`
 - nixpkgs: `/nix/store/cqc0v97xrvc6pvy6lxvrk9ly0k3w1x8b-nixos/nixos`

### Notify maintainers

@Sigmanificient and @ByteSudoer 

---

**Note for Maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414923
