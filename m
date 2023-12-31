From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: drbd-utils
Date: Sun, 31 Dec 2023 13:44:15 +0000
Message-ID: <277921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277921
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. clone and checkout https://github.com/birkb/nixpkgs/tree/drbd-kernel-module
2. `export NIXPKGS=/home/user/nixpkgs`
3. `nix-build $NIXPKGS -A drbd-utils`

### Build log
```
these 3 derivations will be built:
  /nix/store/2a4v0gvj65c6rjn89bgm6xlb8wm8hgz2-drbd-utils-9.27.0.drv
  /nix/store/djsmrl37m7qs2j9cac87wjrnd8mj591d-ocf-resource-agents.drv
  /nix/store/sanl8fjfnc1qwqwxzjqc030jxn58hizr-drbd-utils-9.27.0.drv
building '/nix/store/2a4v0gvj65c6rjn89bgm6xlb8wm8hgz2-drbd-utils-9.27.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/m6qc3bxh9kibdw9k6knp6bfdw1iqgq79-drbd-utils-9.27.0.tar.gz
source root is drbd-utils-9.27.0
setting SOURCE_DATE_EPOCH to timestamp 1703246308 of file drbd-utils-9.27.0/drbd-utils.spdx
Running phase: patchPhase
patching script interpreter paths in .
./scripts/drbd-overview.pl: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/fx9hkrym88ahxkibcqnkl8907vakbqvg-perl-5.38.2/bin/perl"
./scripts/stonith_admin-fence-peer.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
./scripts/notify.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./scripts/drbd-service-shim.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./scripts/drbd: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./scripts/VCS/DRBDConfigure/offline: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
./scripts/VCS/DRBDConfigure/monitor: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
./scripts/VCS/DRBDConfigure/online: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
./scripts/VCS/DRBDPrimary/offline: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
./scripts/VCS/DRBDPrimary/monitor: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
./scripts/VCS/DRBDPrimary/online: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
./scripts/crm-fence-peer.9.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./scripts/drbddisk: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./scripts/ocf.ra.wrapper.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./scripts/drbd.sh.rhcs: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./scripts/crm-fence-peer.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./scripts/block-drbd: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./scripts/outdate-peer.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./scripts/drbd.ocf: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./scripts/drbd-wait-promotable.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./scripts/drbd-attr: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./scripts/snapshot-resync-target-lvm.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./tests/run.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
./autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
./user/shared/drbd_buildtag.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
substituteStream(): WARNING: pattern 'http://www.oasis-open.org/docbook/xml/4.4/docbookx.dtd' doesn't match anything in file 'documentation/ra2refentry.xsl'
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: -j4 SHELL=/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash SOURCE_DATE_EPOCH=1 WANT_DRBD_REPRODUCIBLE_BUILD=1
make: *** No targets specified and no makefile found.  Stop.
error: builder for '/nix/store/2a4v0gvj65c6rjn89bgm6xlb8wm8hgz2-drbd-utils-9.27.0.drv' failed with exit code 2;
       last 10 log lines:
       > ./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
       > ./autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh"
       > ./user/shared/drbd_buildtag.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash"
       > substituteStream(): WARNING: pattern 'http://www.oasis-open.org/docbook/xml/4.4/docbookx.dtd' doesn't match anything in file 'documentation/ra2refentry.xsl'
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: -j4 SHELL=/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash SOURCE_DATE_EPOCH=1 WANT_DRBD_REPRODUCIBLE_BUILD=1
       > make: *** No targets specified and no makefile found.  Stop.
       For full logs, run 'nix-store -l /nix/store/2a4v0gvj65c6rjn89bgm6xlb8wm8hgz2-drbd-utils-9.27.0.drv'.
error: 1 dependencies of derivation '/nix/store/djsmrl37m7qs2j9cac87wjrnd8mj591d-ocf-resource-agents.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sanl8fjfnc1qwqwxzjqc030jxn58hizr-drbd-utils-9.27.0.drv' failed to build
```
### Additional context

- I have renamed the `drbd` package to [drbd-utils](https://github.com/birkb/nixpkgs/tree/drbd-kernel-module/pkgs/os-specific/linux/drbd-utils) to avoid confusion with the out-of-tree DRBD kernel driver that i want to add too.
- the `configurePhase` returns `no configure script, doing nothing`, but the configure script is part of the [source archive](https://pkg.linbit.com//downloads/drbd/utils/drbd-utils-9.27.0.tar.gz)
- a manual `nix-shell -E 'with import <nixpkgs> { }; callPackage nixpkgs/pkgs/os-specific/linux/drbd-utils { }'` with the following steps is successful
```
cd $(mktemp -d)
unpackPhase
cd $sourceRoot
patchPhase
updateAutotoolsGnuConfigScriptsPhase
configurePhase
buildPhase
```
- [pkgs/top-level/all-packages.nix](https://github.com/birkb/nixpkgs/blob/drbd-kernel-module/pkgs/top-level/all-packages.nix#L27824)
- [nixos/modules/services/network-filesystems/drbd.nix](nixos/modules/services/network-filesystems/drbd.nix)

### Notify maintainers

@astro @ryantm

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.2321.5ddac5872d39`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277921
