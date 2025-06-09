From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8852bu: unstable-2024-05-25 -> unstable-2025-05-18; unbreak
Date: Mon, 09 Jun 2025 07:14:33 +0000
Message-ID: <410551.c2954899176@nixpkgs.nixlore.dev>
In-Reply-To: <410551@nixpkgs.nixlore.dev>
References: <410551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410551#issuecomment-2954899176
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 410551`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/15527974414

---
### `x86_64-linux` (sandbox = true)

  :x: 2 packages failed to build:

- linuxPackages_5_10_hardened.rtl8852bu (linuxKernel.packages.linux_5_10_hardened.rtl8852bu)
- linuxPackages_5_15_hardened.rtl8852bu (linuxKernel.packages.linux_5_15_hardened.rtl8852bu)

  :white_check_mark: 21 packages built:

- linuxKernel.packages.linux_5_10.rtl8852bu
- linuxKernel.packages.linux_5_15.rtl8852bu
- linuxKernel.packages.linux_5_4.rtl8852bu
- linuxKernel.packages.linux_6_1.rtl8852bu
- linuxPackages.rtl8852bu (linuxKernel.packages.linux_6_12.rtl8852bu)
- linuxPackages_hardened.rtl8852bu (linuxPackages_6_12_hardened.rtl8852bu)
- linuxKernel.packages.linux_6_13.rtl8852bu
- linuxPackages_6_13_hardened.rtl8852bu (linuxKernel.packages.linux_6_13_hardened.rtl8852bu)
- linuxKernel.packages.linux_6_14.rtl8852bu
- linuxPackages_6_14_hardened.rtl8852bu (linuxKernel.packages.linux_6_14_hardened.rtl8852bu)
- linuxPackages_latest.rtl8852bu (linuxKernel.packages.linux_6_15.rtl8852bu)
- linuxPackages_6_1_hardened.rtl8852bu (linuxKernel.packages.linux_6_1_hardened.rtl8852bu)
- linuxKernel.packages.linux_6_6.rtl8852bu
- linuxPackages_6_6_hardened.rtl8852bu (linuxKernel.packages.linux_6_6_hardened.rtl8852bu)
- linuxPackages_ham.rtl8852bu (linuxKernel.packages.linux_ham.rtl8852bu)
- linuxPackages_latest-libre.rtl8852bu (linuxKernel.packages.linux_latest_libre.rtl8852bu)
- linuxPackages-libre.rtl8852bu (linuxKernel.packages.linux_libre.rtl8852bu)
- linuxPackages_lqx.rtl8852bu (linuxKernel.packages.linux_lqx.rtl8852bu)
- linuxPackages_xanmod.rtl8852bu (linuxKernel.packages.linux_xanmod.rtl8852bu)
- linuxPackages_xanmod_latest.rtl8852bu (linuxKernel.packages.linux_xanmod_latest.rtl8852bu, linuxPackages_xanmod_stable.rtl8852bu)
- linuxPackages_zen.rtl8852bu (linuxKernel.packages.linux_zen.rtl8852bu)

---

Error logs: `x86_64-linux`

linuxPackages_5_10_hardened.rtl8852bu
<pre>  CC [M]  /build/source/phl/phl_diagnose.o
  CC [M]  /build/source/phl/phl_ps.o
  CC [M]  /build/source/phl/test/phl_ps_dbg_cmd.o
  CC [M]  /build/source/phl/phl_cmd_ps.o
  CC [M]  /build/source/phl/phl_cmd_dispatch_engine.o
  CC [M]  /build/source/phl/phl_cmd_dispatcher.o
  CC [M]  /build/source/phl/phl_cmd_dispr_controller.o
/build/source/phl/phl_cmd_ps.c: In function 'phl_register_ps_module':
/build/source/phl/phl_cmd_ps.c:2517:44: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [8;;[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init-Werror=designated-init8;;]](https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init%07-Werror=designated-init8;;%07])
 2517 |         struct phl_bk_module_ops bk_ops = {0};
      |                                            ^
/build/source/phl/phl_cmd_ps.c:2517:44: note: (near initialization for 'bk_ops')
/build/source/phl/phl_cmd_ps.c:2517:44: error: invalid initializer
/build/source/phl/phl_cmd_ps.c:2517:44: note: (near initialization for 'bk_ops.<anonymous>')
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/bxy7z74azcd6ind0fn6q2asbgnlkw34i-linux-hardened-5.10.237-dev/lib/modules/5.10.237-hardened1/source/scripts/Makefile.build:286: /build/source/phl/phl_cmd_ps.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/bxy7z74azcd6ind0fn6q2asbgnlkw34i-linux-hardened-5.10.237-dev/lib/modules/5.10.237-hardened1/source/Makefile:1840: /build/source] Error 2
make[1]: *** [/nix/store/bxy7z74azcd6ind0fn6q2asbgnlkw34i-linux-hardened-5.10.237-dev/lib/modules/5.10.237-hardened1/source/Makefile:192: __sub-make] Error 2
make: *** [Makefile:859: modules] Error 2</pre>

linuxPackages_5_15_hardened.rtl8852bu
<pre>  CC [M]  /build/source/phl/phl_ie.o
  CC [M]  /build/source/phl/phl_diagnose.o
  CC [M]  /build/source/phl/phl_ps.o
  CC [M]  /build/source/phl/test/phl_ps_dbg_cmd.o
  CC [M]  /build/source/phl/phl_cmd_ps.o
  CC [M]  /build/source/phl/phl_cmd_dispatch_engine.o
  CC [M]  /build/source/phl/phl_cmd_dispatcher.o
  CC [M]  /build/source/phl/phl_cmd_dispr_controller.o
/build/source/phl/phl_cmd_ps.c: In function 'phl_register_ps_module':
/build/source/phl/phl_cmd_ps.c:2517:44: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [8;;[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init-Werror=designated-init8;;]](https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init%07-Werror=designated-init8;;%07])
 2517 |         struct phl_bk_module_ops bk_ops = {0};
      |                                            ^
/build/source/phl/phl_cmd_ps.c:2517:44: note: (near initialization for 'bk_ops')
/build/source/phl/phl_cmd_ps.c:2517:44: error: invalid initializer
/build/source/phl/phl_cmd_ps.c:2517:44: note: (near initialization for 'bk_ops.<anonymous>')
cc1: some warnings being treated as errors
make[2]: *** [/nix/store/zmg153kmdrraarxb29dxybl70n4f609a-linux-hardened-5.15.184-dev/lib/modules/5.15.184-hardened1/source/scripts/Makefile.build:289: /build/source/phl/phl_cmd_ps.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/nix/store/zmg153kmdrraarxb29dxybl70n4f609a-linux-hardened-5.15.184-dev/lib/modules/5.15.184-hardened1/source/Makefile:1914: /build/source] Error 2
make: *** [Makefile:859: modules] Error 2</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 19 packages failed to build:

- linuxKernel.packages.linux_5_10.rtl8852bu
- linuxPackages_5_10_hardened.rtl8852bu (linuxKernel.packages.linux_5_10_hardened.rtl8852bu)
- linuxKernel.packages.linux_5_15.rtl8852bu
- linuxPackages_5_15_hardened.rtl8852bu (linuxKernel.packages.linux_5_15_hardened.rtl8852bu)
- linuxKernel.packages.linux_5_4.rtl8852bu
- linuxKernel.packages.linux_6_1.rtl8852bu
- linuxPackages.rtl8852bu (linuxKernel.packages.linux_6_12.rtl8852bu)
- linuxPackages_hardened.rtl8852bu (linuxPackages_6_12_hardened.rtl8852bu)
- linuxKernel.packages.linux_6_13.rtl8852bu
- linuxPackages_6_13_hardened.rtl8852bu (linuxKernel.packages.linux_6_13_hardened.rtl8852bu)
- linuxKernel.packages.linux_6_14.rtl8852bu
- linuxPackages_6_14_hardened.rtl8852bu (linuxKernel.packages.linux_6_14_hardened.rtl8852bu)
- linuxPackages_latest.rtl8852bu (linuxKernel.packages.linux_6_15.rtl8852bu)
- linuxPackages_6_1_hardened.rtl8852bu (linuxKernel.packages.linux_6_1_hardened.rtl8852bu)
- linuxKernel.packages.linux_6_6.rtl8852bu
- linuxPackages_6_6_hardened.rtl8852bu (linuxKernel.packages.linux_6_6_hardened.rtl8852bu)
- linuxPackages_ham.rtl8852bu (linuxKernel.packages.linux_ham.rtl8852bu)
- linuxPackages_latest-libre.rtl8852bu (linuxKernel.packages.linux_latest_libre.rtl8852bu)
- linuxPackages-libre.rtl8852bu (linuxKernel.packages.linux_libre.rtl8852bu)

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/5.10.238/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/5.10.238/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxPackages_5_10_hardened.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/5.10.237-hardened1/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/5.10.237-hardened1/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/5.15.185/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/5.15.185/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxPackages_5_15_hardened.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/5.15.184-hardened1/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/5.15.184-hardened1/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxKernel.packages.linux_6_1.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/6.1.141/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/6.1.141/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxPackages.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/6.12.32/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/6.12.32/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxPackages_hardened.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/6.12.30-hardened1/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/6.12.30-hardened1/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxKernel.packages.linux_6_13.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/6.13.12/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/6.13.12/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxPackages_6_13_hardened.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/6.13.12-hardened1/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/6.13.12-hardened1/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxKernel.packages.linux_6_14.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/6.14.10/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/6.14.10/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxPackages_6_14_hardened.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/6.14.8-hardened1/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/6.14.8-hardened1/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxPackages_latest.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/6.15.1/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/6.15.1/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxPackages_6_1_hardened.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/6.1.140-hardened1/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/6.1.140-hardened1/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxKernel.packages.linux_6_6.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/6.6.93/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/6.6.93/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxPackages_6_6_hardened.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/6.6.92-hardened1/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/6.6.92-hardened1/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxPackages_latest-libre.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/6.15.1-gnu/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/6.15.1-gnu/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>

linuxPackages-libre.rtl8852bu
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dinsdcnld4d35hacq58dsgqwjdslmvj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
make ARCH=arm64 CROSS_COMPILE= -C /lib/modules/6.12.32-gnu/build M=/build/source KBUILD_MODPOST_WARN=1 modules
make[1]: Entering directory '/build/source'
make[1]: *** /lib/modules/6.12.32-gnu/build: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: modules] Error 2</pre>
