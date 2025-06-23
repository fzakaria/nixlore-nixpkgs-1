From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnat-bootstrap: remove ld binaries
Date: Mon, 23 Jun 2025 14:51:45 +0000
Message-ID: <419162.c2996805721@nixpkgs.nixlore.dev>
In-Reply-To: <419162@nixpkgs.nixlore.dev>
References: <419162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419162#issuecomment-2996805721
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419162`
Commit: `9498fb083ca2248aeb80cceb70fdf516f6c77190`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- gnat12Packages.gpr2
- gnat13Packages.gpr2

  :x: 5 packages failed to build:

- ghdl-gcc
- gnat11
- gnat11.info
- gnat11.man
- gnat14Packages.gpr2

  :white_check_mark: 117 packages built:

- alire
- coreboot-toolchain.aarch64
- coreboot-toolchain.arm
- coreboot-toolchain.i386
- coreboot-toolchain.ppc64
- coreboot-toolchain.riscv
- coreboot-toolchain.x64
- eepers
- florist
- ghdl (ghdl-mcode)
- ghdl-llvm
- gnat
- gnat-bootstrap
- gnat-bootstrap11
- gnat-bootstrap13
- gnat-bootstrap14
- gnat.info
- gnat.man
- gnat12
- gnat12.info
- gnat12.man
- gnat12Packages.gnatcoll-core
- gnat12Packages.gnatcoll-cpp
- gnat12Packages.gnatcoll-db2ada
- gnat12Packages.gnatcoll-gmp
- gnat12Packages.gnatcoll-iconv
- gnat12Packages.gnatcoll-lzma
- gnat12Packages.gnatcoll-omp
- gnat12Packages.gnatcoll-postgres
- gnat12Packages.gnatcoll-python3
- gnat12Packages.gnatcoll-readline
- gnat12Packages.gnatcoll-sql
- gnat12Packages.gnatcoll-sqlite
- gnat12Packages.gnatcoll-syslog
- gnat12Packages.gnatcoll-xref
- gnat12Packages.gnatcoll-zlib
- gnat12Packages.gnatinspect
- gnat12Packages.gnatprove
- gnat12Packages.gprbuild
- gnat12Packages.gprbuild-boot
- gnat12Packages.xmlada
- gnat13Packages.gnatcoll-core
- gnat13Packages.gnatcoll-cpp
- gnat13Packages.gnatcoll-db2ada
- gnat13Packages.gnatcoll-gmp
- gnat13Packages.gnatcoll-iconv
- gnat13Packages.gnatcoll-lzma
- gnat13Packages.gnatcoll-omp
- gnat13Packages.gnatcoll-postgres
- gnat13Packages.gnatcoll-python3
- gnat13Packages.gnatcoll-readline
- gnat13Packages.gnatcoll-sql
- gnat13Packages.gnatcoll-sqlite
- gnat13Packages.gnatcoll-syslog
- gnat13Packages.gnatcoll-xref
- gnat13Packages.gnatcoll-zlib
- gnat13Packages.gnatinspect
- gnat13Packages.gnatprove
- gnat13Packages.gprbuild
- gnat13Packages.gprbuild-boot
- gnat13Packages.xmlada
- gnat14
- gnat14.info
- gnat14.man
- gnat14Packages.gnatcoll-core
- gnat14Packages.gnatcoll-cpp
- gnat14Packages.gnatcoll-db2ada
- gnat14Packages.gnatcoll-gmp
- gnat14Packages.gnatcoll-iconv
- gnat14Packages.gnatcoll-lzma
- gnat14Packages.gnatcoll-omp
- gnat14Packages.gnatcoll-postgres
- gnat14Packages.gnatcoll-python3
- gnat14Packages.gnatcoll-readline
- gnat14Packages.gnatcoll-sql
- gnat14Packages.gnatcoll-sqlite
- gnat14Packages.gnatcoll-syslog
- gnat14Packages.gnatcoll-xref
- gnat14Packages.gnatcoll-zlib
- gnat14Packages.gnatinspect
- gnat14Packages.gnatprove
- gnat14Packages.gprbuild
- gnat14Packages.gprbuild-boot
- gnat14Packages.xmlada
- gnat15
- gnat15.info
- gnat15.man
- gnat15Packages.gnatcoll-core
- gnat15Packages.gnatcoll-cpp
- gnat15Packages.gnatcoll-db2ada
- gnat15Packages.gnatcoll-gmp
- gnat15Packages.gnatcoll-iconv
- gnat15Packages.gnatcoll-lzma
- gnat15Packages.gnatcoll-omp
- gnat15Packages.gnatcoll-postgres
- gnat15Packages.gnatcoll-python3
- gnat15Packages.gnatcoll-readline
- gnat15Packages.gnatcoll-sql
- gnat15Packages.gnatcoll-sqlite
- gnat15Packages.gnatcoll-syslog
- gnat15Packages.gnatcoll-xref
- gnat15Packages.gnatcoll-zlib
- gnat15Packages.gnatinspect
- gnat15Packages.gpr2
- gnat15Packages.gprbuild
- gnat15Packages.gprbuild-boot
- gnat15Packages.xmlada
- powerjoular
- python312Packages.cocotb
- python312Packages.cocotb.dist
- python312Packages.myhdl
- python312Packages.myhdl.dist
- python313Packages.cocotb
- python313Packages.cocotb.dist
- python313Packages.myhdl
- python313Packages.myhdl.dist
- yosys-ghdl

---

Error logs: `x86_64-linux`

ghdl-gcc
<pre>checking whether gcc supports -Wall... yes
checking for socket libraries... checking for connect... yes
checking for gethostbyname... yes

checking for exported symbols... yes
checking for -rdynamic... yes
checking for library containing dlopen... none required
checking for -fPIC -shared... yes
checking for socketpair... yes
checking for select... yes
checking for fork... yes
configure: updating cache ./config.cache
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating cc1plugin-config.h
config.status: executing depfiles commands
config.status: executing libtool commands
make[1]: Leaving directory '/build/source/gcc-objs'
make: *** [Makefile:1041: all] Error 2</pre>

gnat14Packages.gpr2
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/rlr1p5yp3c3py2jq6w9aim9p3h0nhq72-gpr2-with-gprconfig_kb-25.0.tgz
source root is gpr
setting SOURCE_DATE_EPOCH to timestamp 1730300154 of file "gpr/gpr2.gpr"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash prefix=\$\(out\) PROCESSORS=\$\(NIX_BUILD_CORES\) ENABLE_SHARED=yes GPR2_BUILD=release
.build/kb/collect_kb -o .build/kb ./../gprconfig_kb/db
/nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash: line 1: .build/kb/collect_kb: Permission denied
make: *** [Makefile:167: .build/kb/gpr2-kb-embedded.adb] Error 126</pre>
