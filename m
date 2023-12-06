From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wakelan
Date: Wed, 06 Dec 2023 11:29:11 +0000
Message-ID: <272454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272454
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build wakelan on aarch64-darwin

### Build log

```
building '/nix/store/dng0nlzhmysspsngwv769zkz0k9pgip8-wakelan-1.1.drv'...
building '/nix/store/bvnagdyi0rg8hr1q0bx9bks5q7crxwam-builder.pl.drv'...
unpacking sources
unpacking source archive /nix/store/ir3p11hr661mvy3zz1c46pz1axpwvzzl-wakelan-1.1.tar.gz
source root is wakelan-1.1
setting SOURCE_DATE_EPOCH to timestamp 904463817 of file wakelan-1.1/wakelan.spec
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
configure flags: --prefix=/nix/store/a7zfpalhnvva7124cmq4f6g3m537z6m7-wakelan-1.1
creating cache ./config.cache
checking for gcc... clang
checking whether the C compiler (clang  ) works... no
configure: error: installation or configuration problem: C compiler cannot create executables.
error: builder for '/nix/store/dng0nlzhmysspsngwv769zkz0k9pgip8-wakelan-1.1.drv' failed with exit code 1;
       last 10 log lines:
       > source root is wakelan-1.1
       > setting SOURCE_DATE_EPOCH to timestamp 904463817 of file wakelan-1.1/wakelan.spec
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > configure flags: --prefix=/nix/store/a7zfpalhnvva7124cmq4f6g3m537z6m7-wakelan-1.1
       > creating cache ./config.cache
       > checking for gcc... clang
       > checking whether the C compiler (clang  ) works... no
       > configure: error: installation or configuration problem: C compiler cannot create executables.
       For full logs, run 'nix log /nix/store/dng0nlzhmysspsngwv769zkz0k9pgip8-wakelan-1.1.drv'.
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@viric

### Metadata

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(personal): `"darwin, home-manager-22.11.tar.gz"`
 - channels(max): `"darwin, home-manager-23.11.tar.gz"`
 - channels(root): `"nixpkgs-23.11-darwin, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272454
