From: "ErdiVamir" <ErdiVamir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tauon
Date: Thu, 22 Aug 2024 17:05:15 +0000
Message-ID: <336582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336582
X-GitHub-Login: ErdiVamir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *tauon*

### Build log

```
error: builder for '/nix/store/s5781zpvj3sgl2fszdvl4243i1w1v9gs-tauon-7.8.0.drv' failed with exit code 127;
       last 10 log lines:
       > substituteStream() in derivation tauon-7.8.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'tauon.py')
       > substituteStream() in derivation tauon-7.8.0: WARNING: pattern lib/libphazor.so doesn't match anything in file 't_modules/t_main.py'
       > patching script interpreter paths in compile-phazor.sh
       > compile-phazor.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash"
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > /nix/store/hix7sl0wxajb5aq14afjdvzc3w0i8b14-stdenv-linux/setup: line 226: ./compile-phazor.sh: cannot execute: required file not found
       For full logs, run 'nix log /nix/store/s5781zpvj3sgl2fszdvl4243i1w1v9gs-tauon-7.8.0.drv'.
error: 1 dependencies of derivation '/nix/store/gnnnhddc537bqg474ksh8452hgdk3rzp-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dyazhjrjn15n8i825x903sgwnqc3mfwk-home-manager-generation.drv' failed to build
```

### Additional context

Add any other context about the problem here.

### Notify maintainers


@jansol 


### Metadata


```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.45, NixOS, 24.11 (Vicuna), 24.11.20240814.c3aa7b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-23.11"`
 - channels(e14): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/e14/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336582
