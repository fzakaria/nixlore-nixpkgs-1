From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8852au: fix build
Date: Mon, 26 May 2025 14:35:28 +0000
Message-ID: <410672.c2909959108@nixpkgs.nixlore.dev>
In-Reply-To: <410672@nixpkgs.nixlore.dev>
References: <410672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410672#issuecomment-2909959108
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 410672`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/15232258365

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.rtl8852au
- linuxPackages_5_4_hardened.rtl8852au

  :x: 2 packages failed to build:

- linuxPackages_5_10_hardened.rtl8852au (linuxKernel.packages.linux_5_10_hardened.rtl8852au)
- linuxPackages_5_15_hardened.rtl8852au (linuxKernel.packages.linux_5_15_hardened.rtl8852au)

  :white_check_mark: 20 packages built:

- linuxKernel.packages.linux_5_10.rtl8852au
- linuxKernel.packages.linux_5_15.rtl8852au
- linuxKernel.packages.linux_5_4.rtl8852au
- linuxKernel.packages.linux_6_1.rtl8852au
- linuxPackages.rtl8852au (linuxKernel.packages.linux_6_12.rtl8852au)
- linuxPackages_hardened.rtl8852au (linuxPackages_6_12_hardened.rtl8852au)
- linuxKernel.packages.linux_6_13.rtl8852au
- linuxPackages_6_13_hardened.rtl8852au (linuxKernel.packages.linux_6_13_hardened.rtl8852au)
- linuxPackages_latest.rtl8852au (linuxKernel.packages.linux_6_14.rtl8852au)
- linuxPackages_6_14_hardened.rtl8852au (linuxKernel.packages.linux_6_14_hardened.rtl8852au)
- linuxPackages_6_1_hardened.rtl8852au (linuxKernel.packages.linux_6_1_hardened.rtl8852au)
- linuxKernel.packages.linux_6_6.rtl8852au
- linuxPackages_6_6_hardened.rtl8852au (linuxKernel.packages.linux_6_6_hardened.rtl8852au)
- linuxPackages_ham.rtl8852au (linuxKernel.packages.linux_ham.rtl8852au)
- linuxPackages_latest-libre.rtl8852au (linuxKernel.packages.linux_latest_libre.rtl8852au)
- linuxPackages-libre.rtl8852au (linuxKernel.packages.linux_libre.rtl8852au)
- linuxPackages_lqx.rtl8852au (linuxKernel.packages.linux_lqx.rtl8852au)
- linuxPackages_xanmod.rtl8852au (linuxKernel.packages.linux_xanmod.rtl8852au)
- linuxPackages_xanmod_latest.rtl8852au (linuxKernel.packages.linux_xanmod_latest.rtl8852au, linuxPackages_xanmod_stable.rtl8852au)
- linuxPackages_zen.rtl8852au (linuxKernel.packages.linux_zen.rtl8852au)

---

Error logs: `x86_64-linux`

linuxPackages_5_10_hardened.rtl8852au
<pre>  343 |         struct phl_bk_module_ops bk_ops = {0};
      |                                            ^
/build/source/phl/phl_cmd_btc.c:343:44: note: (near initialization for 'bk_ops')
/build/source/phl/phl_cmd_btc.c:343:44: error: invalid initializer
/build/source/phl/phl_cmd_btc.c:343:44: note: (near initialization for 'bk_ops.<anonymous>')
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/dxx0jy914w5l1zs41drm7a32g7pynynj-linux-hardened-5.10.237-dev/lib/modules/5.10.237-hardened1/source/scripts/Makefile.build:286: /build/source/phl/phl_cmd_btc.o] Error 1
make[3]: *** Waiting for unfinished jobs....
/build/source/phl/phl_cmd_ps.c: In function 'phl_register_ps_module':
/build/source/phl/phl_cmd_ps.c:1504:44: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [8;;[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init-Werror=designated-init8;;]](https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init%07-Werror=designated-init8;;%07])
 1504 |         struct phl_bk_module_ops bk_ops = {0};
      |                                            ^
/build/source/phl/phl_cmd_ps.c:1504:44: note: (near initialization for 'bk_ops')
/build/source/phl/phl_cmd_ps.c:1504:44: error: invalid initializer
/build/source/phl/phl_cmd_ps.c:1504:44: note: (near initialization for 'bk_ops.<anonymous>')
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/dxx0jy914w5l1zs41drm7a32g7pynynj-linux-hardened-5.10.237-dev/lib/modules/5.10.237-hardened1/source/scripts/Makefile.build:286: /build/source/phl/phl_cmd_ps.o] Error 1
make[2]: *** [/nix/store/dxx0jy914w5l1zs41drm7a32g7pynynj-linux-hardened-5.10.237-dev/lib/modules/5.10.237-hardened1/source/Makefile:1840: /build/source] Error 2
make[1]: *** [/nix/store/dxx0jy914w5l1zs41drm7a32g7pynynj-linux-hardened-5.10.237-dev/lib/modules/5.10.237-hardened1/source/Makefile:192: __sub-make] Error 2
make: *** [Makefile:639: modules] Error 2</pre>

linuxPackages_5_15_hardened.rtl8852au
<pre>/build/source/phl/phl_cmd_btc.c:343:44: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [8;;[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init-Werror=designated-init8;;]](https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init%07-Werror=designated-init8;;%07])
  343 |         struct phl_bk_module_ops bk_ops = {0};
      |                                            ^
/build/source/phl/phl_cmd_btc.c:343:44: note: (near initialization for 'bk_ops')
/build/source/phl/phl_cmd_btc.c:343:44: error: invalid initializer
/build/source/phl/phl_cmd_btc.c:343:44: note: (near initialization for 'bk_ops.<anonymous>')
cc1: some warnings being treated as errors
make[2]: *** [/nix/store/vf1hpv6yca3118rcc2crm3rxkpadj7z4-linux-hardened-5.15.182-dev/lib/modules/5.15.182-hardened1/source/scripts/Makefile.build:289: /build/source/phl/phl_cmd_btc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/source/phl/phl_cmd_ps.c: In function 'phl_register_ps_module':
/build/source/phl/phl_cmd_ps.c:1504:44: error: positional initialization of field in 'struct' declared with 'designated_init' attribute [8;;[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init-Werror=designated-init8;;]](https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdesignated-init%07-Werror=designated-init8;;%07])
 1504 |         struct phl_bk_module_ops bk_ops = {0};
      |                                            ^
/build/source/phl/phl_cmd_ps.c:1504:44: note: (near initialization for 'bk_ops')
/build/source/phl/phl_cmd_ps.c:1504:44: error: invalid initializer
/build/source/phl/phl_cmd_ps.c:1504:44: note: (near initialization for 'bk_ops.<anonymous>')
cc1: some warnings being treated as errors
make[2]: *** [/nix/store/vf1hpv6yca3118rcc2crm3rxkpadj7z4-linux-hardened-5.15.182-dev/lib/modules/5.15.182-hardened1/source/scripts/Makefile.build:289: /build/source/phl/phl_cmd_ps.o] Error 1
make[1]: *** [/nix/store/vf1hpv6yca3118rcc2crm3rxkpadj7z4-linux-hardened-5.15.182-dev/lib/modules/5.15.182-hardened1/source/Makefile:1914: /build/source] Error 2
make: *** [Makefile:639: modules] Error 2</pre>

---
### `aarch64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.rtl8852au
- linuxKernel.packages.linux_lqx.rtl8852au
- linuxKernel.packages.linux_xanmod.rtl8852au
- linuxKernel.packages.linux_xanmod_latest.rtl8852au
- linuxKernel.packages.linux_xanmod_stable.rtl8852au
- linuxKernel.packages.linux_zen.rtl8852au
- linuxPackages_5_4_hardened.rtl8852au
- linuxPackages_lqx.rtl8852au
- linuxPackages_xanmod.rtl8852au
- linuxPackages_xanmod_latest.rtl8852au
- linuxPackages_xanmod_stable.rtl8852au
- linuxPackages_zen.rtl8852au

  :x: 18 packages failed to build:

- linuxKernel.packages.linux_5_10.rtl8852au
- linuxPackages_5_10_hardened.rtl8852au (linuxKernel.packages.linux_5_10_hardened.rtl8852au)
- linuxKernel.packages.linux_5_15.rtl8852au
- linuxPackages_5_15_hardened.rtl8852au (linuxKernel.packages.linux_5_15_hardened.rtl8852au)
- linuxKernel.packages.linux_5_4.rtl8852au
- linuxKernel.packages.linux_6_1.rtl8852au
- linuxPackages.rtl8852au (linuxKernel.packages.linux_6_12.rtl8852au)
- linuxPackages_hardened.rtl8852au (linuxPackages_6_12_hardened.rtl8852au)
- linuxKernel.packages.linux_6_13.rtl8852au
- linuxPackages_6_13_hardened.rtl8852au (linuxKernel.packages.linux_6_13_hardened.rtl8852au)
- linuxPackages_latest.rtl8852au (linuxKernel.packages.linux_6_14.rtl8852au)
- linuxPackages_6_14_hardened.rtl8852au (linuxKernel.packages.linux_6_14_hardened.rtl8852au)
- linuxPackages_6_1_hardened.rtl8852au (linuxKernel.packages.linux_6_1_hardened.rtl8852au)
- linuxKernel.packages.linux_6_6.rtl8852au
- linuxPackages_6_6_hardened.rtl8852au (linuxKernel.packages.linux_6_6_hardened.rtl8852au)
- linuxPackages_ham.rtl8852au (linuxKernel.packages.linux_ham.rtl8852au)
- linuxPackages_latest-libre.rtl8852au (linuxKernel.packages.linux_latest_libre.rtl8852au)
- linuxPackages-libre.rtl8852au (linuxKernel.packages.linux_libre.rtl8852au)

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.rtl8852au
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/15n0gdj62y8qz7gnwgsgx1yqx71hl1m3-115.patch
patching file os_dep/linux/ioctl_cfg80211.c
patching file os_dep/linux/ioctl_cfg80211.c
patching file os_dep/osdep_service_linux.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash ARCH=arm64 CONFIG_PLATFORM_I386_PC=n CONFIG_PLATFORM_ARM_RPI=y
#rm -f .symvers.8852au
make ARCH=arm64 CROSS_COMPILE= -C  M=/build/source  modules
make[1]: Entering directory '/build/source'
make[1]: *** M=/build/source: No such file or directory.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:639: modules] Error 2</pre>
