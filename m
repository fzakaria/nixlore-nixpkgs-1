From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_4.configfile: fix build for aarch64
Date: Tue, 30 Sep 2025 02:35:39 +0000
Message-ID: <375078.c3349720059@nixpkgs.nixlore.dev>
In-Reply-To: <375078@nixpkgs.nixlore.dev>
References: <375078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375078#issuecomment-3349720059
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375078 --package linuxKernel.packages.linux_rt_5_15.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rt_5_4.kernel.configfile --package linuxKernel.packages.linux_lqx.kernel.configfile --package linuxKernel.packages.linux_testing.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_6_16.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_zen.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_libre.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_xanmod_stable.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_latest_libre.kernel.configfile --package linuxKernel.packages.linux_rt_5_10.kernel.configfile --package linuxKernel.packages.linux_rt_5_4.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_5_10.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_testing.kernel.configfile --package linuxKernel.packages.linux_rpi4.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_6_12_hardened.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_5_4.kernel.configfile --package linuxKernel.packages.linux_libre.kernel.configfile --package linuxKernel.packages.linux_latest_libre.kernel.configfile --package linuxKernel.packages.linux_xanmod_stable.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rpi1.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_6_1.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rt_6_6.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_xanmod.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rpi3.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rpi4.kernel.configfile --package linuxKernel.packages.linux_rt_6_1.kernel.configfile --package linuxKernel.packages.linux_5_4.kernel.configfile --package linuxKernel.packages.linux_zen.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rt_5_15.kernel.configfile --package linuxKernel.packages.linux_6_12_hardened.kernel.configfile --package linuxKernel.packages.linux_hardened.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_5_15.kernel.configfile --package linuxKernel.packages.linux_6_1.kernel.configfile --package linuxKernel.packages.linux_5_10.kernel.configfile --package linuxKernel.packages.linux_5_15.kernel.configfile --package linuxKernel.packages.linux_rt_6_6.kernel.configfile --package linuxKernel.packages.linux_rpi1.kernel.configfile --package linuxKernel.packages.linux_6_12.kernel.configfile --package linuxKernel.packages.linux_rpi3.kernel.configfile --package linuxKernel.packages.linux_6_16.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_hardened.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rt_6_1.kernel.configfile --package linuxKernel.packages.linux_rpi2.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_xanmod_latest.kernel.configfile --package linuxKernel.packages.linux_xanmod_latest.kernel.configfile --package linuxKernel.packages.linux_xanmod.kernel.configfile --package linuxKernel.packages.linux_6_6.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_6_12.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_6_6.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_lqx.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rt_5_10.kernel.configfile --package pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rpi2.kernel.configfile`
Commit: `a7dee2baa9993d6c6c4493cb3ad0cd28fc497ac3`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- linuxKernel.packages.linux_rpi1.kernel.configfile
- linuxKernel.packages.linux_rpi2.kernel.configfile
- linuxKernel.packages.linux_rpi4.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_lqx.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rpi1.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rpi2.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rt_5_10.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rt_5_15.kernel.configfile

  :white_check_mark: 38 packages built:

- linuxKernel.packages.linux_5_10.kernel.configfile
- linuxKernel.packages.linux_5_15.kernel.configfile
- linuxKernel.packages.linux_5_4.kernel.configfile
- linuxKernel.packages.linux_6_1.kernel.configfile
- linuxKernel.packages.linux_6_12.kernel.configfile
- linuxKernel.packages.linux_6_16.kernel.configfile
- linuxKernel.packages.linux_6_6.kernel.configfile
- linuxKernel.packages.linux_hardened.kernel.configfile
- linuxKernel.packages.linux_latest_libre.kernel.configfile
- linuxKernel.packages.linux_libre.kernel.configfile
- linuxKernel.packages.linux_lqx.kernel.configfile
- linuxKernel.packages.linux_rt_5_10.kernel.configfile
- linuxKernel.packages.linux_rt_5_15.kernel.configfile
- linuxKernel.packages.linux_rt_5_4.kernel.configfile
- linuxKernel.packages.linux_rt_6_1.kernel.configfile
- linuxKernel.packages.linux_rt_6_6.kernel.configfile
- linuxKernel.packages.linux_testing.kernel.configfile
- linuxKernel.packages.linux_xanmod.kernel.configfile
- linuxKernel.packages.linux_xanmod_latest.kernel.configfile
- linuxKernel.packages.linux_zen.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_5_10.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_5_15.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_5_4.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_6_1.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_6_12.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_6_16.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_6_6.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_hardened.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_latest_libre.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_libre.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rpi3.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rt_5_4.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rt_6_1.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rt_6_6.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_testing.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_xanmod.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_xanmod_latest.kernel.configfile
- pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_zen.kernel.configfile

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_rpi1.kernel.configfile
<pre>  HOSTCC  scripts/kconfig/confdata.o
  HOSTCC  scripts/kconfig/expr.o
  LEX     scripts/kconfig/lexer.lex.c
  YACC    scripts/kconfig/parser.tab.[ch]
  HOSTCC  scripts/kconfig/lexer.lex.o
  HOSTCC  scripts/kconfig/menu.o
  HOSTCC  scripts/kconfig/parser.tab.o
  HOSTCC  scripts/kconfig/preprocess.o
  HOSTCC  scripts/kconfig/symbol.o
  HOSTCC  scripts/kconfig/util.o
  HOSTLD  scripts/kconfig/conf
***
*** Can&#x27;t find default configuration &quot;arch/x86/configs/bcmrpi_defconfig&quot;!
***
make[3]: *** [../scripts/kconfig/Makefile:102: bcmrpi_defconfig] Error 1
make[2]: *** [/build/source/Makefile:686: bcmrpi_defconfig] Error 2
make[1]: *** [/build/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:224: __sub-make] Error 2
make: Leaving directory &#x27;/build/source&#x27;</pre>

linuxKernel.packages.linux_rpi2.kernel.configfile
<pre>  HOSTCC  scripts/kconfig/confdata.o
  HOSTCC  scripts/kconfig/expr.o
  LEX     scripts/kconfig/lexer.lex.c
  YACC    scripts/kconfig/parser.tab.[ch]
  HOSTCC  scripts/kconfig/lexer.lex.o
  HOSTCC  scripts/kconfig/menu.o
  HOSTCC  scripts/kconfig/parser.tab.o
  HOSTCC  scripts/kconfig/preprocess.o
  HOSTCC  scripts/kconfig/symbol.o
  HOSTCC  scripts/kconfig/util.o
  HOSTLD  scripts/kconfig/conf
***
*** Can&#x27;t find default configuration &quot;arch/x86/configs/bcm2709_defconfig&quot;!
***
make[3]: *** [../scripts/kconfig/Makefile:102: bcm2709_defconfig] Error 1
make[2]: *** [/build/source/Makefile:686: bcm2709_defconfig] Error 2
make[1]: *** [/build/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:224: __sub-make] Error 2
make: Leaving directory &#x27;/build/source&#x27;</pre>

linuxKernel.packages.linux_rpi4.kernel.configfile
<pre>  HOSTCC  scripts/kconfig/confdata.o
  HOSTCC  scripts/kconfig/expr.o
  LEX     scripts/kconfig/lexer.lex.c
  YACC    scripts/kconfig/parser.tab.[ch]
  HOSTCC  scripts/kconfig/lexer.lex.o
  HOSTCC  scripts/kconfig/menu.o
  HOSTCC  scripts/kconfig/parser.tab.o
  HOSTCC  scripts/kconfig/preprocess.o
  HOSTCC  scripts/kconfig/symbol.o
  HOSTCC  scripts/kconfig/util.o
  HOSTLD  scripts/kconfig/conf
***
*** Can&#x27;t find default configuration &quot;arch/x86/configs/bcm2711_defconfig&quot;!
***
make[3]: *** [../scripts/kconfig/Makefile:102: bcm2711_defconfig] Error 1
make[2]: *** [/build/source/Makefile:686: bcm2711_defconfig] Error 2
make[1]: *** [/build/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:224: __sub-make] Error 2
make: Leaving directory &#x27;/build/source&#x27;</pre>

pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_lqx.kernel.configfile
<pre>warning: unused option: ENERGY_MODE
warning: unused option: KEXEC_JUMP
warning: unused option: NUMA_BALANCING
warning: unused option: PARAVIRT_SPINLOCKS
warning: unused option: PCI_XEN
warning: unused option: PERF_EVENTS_AMD_BRS
warning: unused option: PSI
warning: unused option: RCU_BOOST_DELAY
warning: unused option: REISERFS_FS_POSIX_ACL
warning: unused option: REISERFS_FS_SECURITY
warning: unused option: REISERFS_FS_XATTR
warning: unused option: SCHED_AUTOGROUP
warning: unused option: SCHED_CLASS_EXT
warning: unused option: SCHED_CORE
warning: unused option: UCLAMP_TASK_GROUP
warning: unused option: XEN_HAVE_PVMMU
warning: unused option: XEN_MCE_LOG
warning: unused option: XEN_PVH
warning: unused option: XEN_PVHVM
warning: unused option: XEN_SAVE_RESTORE</pre>

pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rpi1.kernel.configfile
<pre>  HOSTCC  scripts/kconfig/confdata.o
  HOSTCC  scripts/kconfig/expr.o
  LEX     scripts/kconfig/lexer.lex.c
  YACC    scripts/kconfig/parser.tab.[ch]
  HOSTCC  scripts/kconfig/lexer.lex.o
  HOSTCC  scripts/kconfig/menu.o
  HOSTCC  scripts/kconfig/parser.tab.o
  HOSTCC  scripts/kconfig/preprocess.o
  HOSTCC  scripts/kconfig/symbol.o
  HOSTCC  scripts/kconfig/util.o
  HOSTLD  scripts/kconfig/conf
***
*** Can&#x27;t find default configuration &quot;arch/arm64/configs/bcmrpi_defconfig&quot;!
***
make[3]: *** [../scripts/kconfig/Makefile:102: bcmrpi_defconfig] Error 1
make[2]: *** [/build/source/Makefile:686: bcmrpi_defconfig] Error 2
make[1]: *** [/build/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:224: __sub-make] Error 2
make: Leaving directory &#x27;/build/source&#x27;</pre>

pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rpi2.kernel.configfile
<pre>  HOSTCC  scripts/kconfig/confdata.o
  HOSTCC  scripts/kconfig/expr.o
  LEX     scripts/kconfig/lexer.lex.c
  YACC    scripts/kconfig/parser.tab.[ch]
  HOSTCC  scripts/kconfig/lexer.lex.o
  HOSTCC  scripts/kconfig/menu.o
  HOSTCC  scripts/kconfig/parser.tab.o
  HOSTCC  scripts/kconfig/preprocess.o
  HOSTCC  scripts/kconfig/symbol.o
  HOSTCC  scripts/kconfig/util.o
  HOSTLD  scripts/kconfig/conf
***
*** Can&#x27;t find default configuration &quot;arch/arm64/configs/bcm2709_defconfig&quot;!
***
make[3]: *** [../scripts/kconfig/Makefile:102: bcm2709_defconfig] Error 1
make[2]: *** [/build/source/Makefile:686: bcm2709_defconfig] Error 2
make[1]: *** [/build/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:224: __sub-make] Error 2
make: Leaving directory &#x27;/build/source&#x27;</pre>

pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rt_5_10.kernel.configfile
<pre>GOT: n
QUESTION: Memtest, NAME: MEMTEST, ALTS: Y/n/?, ANSWER: y
GOT: y
GOT: #
GOT: # No change to .config
GOT: #
GOT: make: Leaving directory &#x27;/build/linux-5.10.240&#x27;
warning: unused option: 9P_FSCACHE
warning: unused option: DRM_VBOXVIDEO
warning: unused option: KEXEC_JUMP
warning: unused option: PARAVIRT_SPINLOCKS
warning: unused option: PCI_XEN
error: option not set correctly: PREEMPT (wanted &#x27;n&#x27;, got &#x27;y&#x27;)
error: unused option: PREEMPT_RT
warning: unused option: VBOXGUEST
warning: unused option: XEN_HAVE_PVMMU
warning: unused option: XEN_MCE_LOG
warning: unused option: XEN_PVH
warning: unused option: XEN_PVHVM
warning: unused option: XEN_SAVE_RESTORE</pre>

pkgsCross.aarch64-multiplatform.linuxKernel.packages.linux_rt_5_15.kernel.configfile
<pre>QUESTION: Microsoft Hyper-V driver testing, NAME: HYPERV_TESTING, ALTS: N/y/?, ANSWER:
GOT:
GOT: #
GOT: # No change to .config
GOT: #
GOT: make: Leaving directory &#x27;/build/linux-5.15.189&#x27;
warning: unused option: 9P_FSCACHE
warning: unused option: ACPI_FPDT
warning: unused option: DRM_VBOXVIDEO
warning: unused option: KEXEC_JUMP
warning: unused option: PARAVIRT_SPINLOCKS
warning: unused option: PCI_XEN
error: option not set correctly: PREEMPT (wanted &#x27;n&#x27;, got &#x27;y&#x27;)
error: unused option: PREEMPT_RT
warning: unused option: VBOXGUEST
warning: unused option: XEN_HAVE_PVMMU
warning: unused option: XEN_MCE_LOG
warning: unused option: XEN_PVH
warning: unused option: XEN_PVHVM
warning: unused option: XEN_SAVE_RESTORE</pre>
