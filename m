From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.mwprocapture: 1.3.0.4390 -> 1.3.4418
Date: Tue, 03 Jun 2025 11:22:34 +0000
Message-ID: <404390.c2934773293@nixpkgs.nixlore.dev>
In-Reply-To: <404390@nixpkgs.nixlore.dev>
References: <404390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404390#issuecomment-2934773293
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404390`
Commit: `499c79c2fc112976100d396c2f1a28f45e3396bb`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.mwprocapture
- linuxPackages_5_4_hardened.mwprocapture

  :x: 4 packages failed to build:

- linuxPackages_latest-libre.mwprocapture (linuxKernel.packages.linux_latest_libre.mwprocapture)
- linuxPackages_lqx.mwprocapture (linuxKernel.packages.linux_lqx.mwprocapture)
- linuxPackages_zen.mwprocapture (linuxKernel.packages.linux_zen.mwprocapture)
- linuxPackages_latest.mwprocapture

  :white_check_mark: 18 packages built:

- linuxKernel.packages.linux_5_10.mwprocapture
- linuxPackages_5_10_hardened.mwprocapture (linuxKernel.packages.linux_5_10_hardened.mwprocapture)
- linuxKernel.packages.linux_5_15.mwprocapture
- linuxPackages_5_15_hardened.mwprocapture (linuxKernel.packages.linux_5_15_hardened.mwprocapture)
- linuxKernel.packages.linux_5_4.mwprocapture
- linuxKernel.packages.linux_6_1.mwprocapture
- linuxPackages.mwprocapture (linuxKernel.packages.linux_6_12.mwprocapture)
- linuxPackages_hardened.mwprocapture (linuxPackages_6_12_hardened.mwprocapture)
- linuxKernel.packages.linux_6_13.mwprocapture
- linuxPackages_6_13_hardened.mwprocapture (linuxKernel.packages.linux_6_13_hardened.mwprocapture)
- linuxKernel.packages.linux_6_14.mwprocapture
- linuxPackages_6_1_hardened.mwprocapture (linuxKernel.packages.linux_6_1_hardened.mwprocapture)
- linuxKernel.packages.linux_6_6.mwprocapture
- linuxPackages_6_6_hardened.mwprocapture (linuxKernel.packages.linux_6_6_hardened.mwprocapture)
- linuxPackages_ham.mwprocapture (linuxKernel.packages.linux_ham.mwprocapture)
- linuxPackages-libre.mwprocapture (linuxKernel.packages.linux_libre.mwprocapture)
- linuxPackages_xanmod.mwprocapture (linuxKernel.packages.linux_xanmod.mwprocapture)
- linuxPackages_xanmod_latest.mwprocapture (linuxKernel.packages.linux_xanmod_latest.mwprocapture, linuxPackages_xanmod_stable.mwprocapture)

---

Error logs: `x86_64-linux`

linuxPackages_latest-libre.mwprocapture
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash KERNELDIR=/nix/store/59hh7kwcv7yq7ndm8hmvrw4mwklwz4l5-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/build
cp ProCaptureLib_64.lib ProCaptureLib.o
touch .ProCaptureLib.o.cmd
make -C /nix/store/59hh7kwcv7yq7ndm8hmvrw4mwklwz4l5-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/build M=/build/ProCaptureForLinux_1.3.4418/src modules
make[1]: Entering directory '/nix/store/59hh7kwcv7yq7ndm8hmvrw4mwklwz4l5-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/build'
make[2]: Entering directory '/build/ProCaptureForLinux_1.3.4418/src'
  CC [M]  sources/dma/mw-dma-mem.o
sources/dma/mw-dma-mem.c:7:10: fatal error: ospi/ospi.h: No such file or directory
    7 | #include "ospi/ospi.h"
      |          ^~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/59hh7kwcv7yq7ndm8hmvrw4mwklwz4l5-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/source/scripts/Makefile.build:203: sources/dma/mw-dma-mem.o] Error 1
make[3]: *** [/nix/store/59hh7kwcv7yq7ndm8hmvrw4mwklwz4l5-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/59hh7kwcv7yq7ndm8hmvrw4mwklwz4l5-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/ProCaptureForLinux_1.3.4418/src'
make[1]: *** [/nix/store/59hh7kwcv7yq7ndm8hmvrw4mwklwz4l5-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/59hh7kwcv7yq7ndm8hmvrw4mwklwz4l5-linux-libre-6.15-dev/lib/modules/6.15.0-gnu/build'
make: *** [Makefile:33: all] Error 2</pre>

linuxPackages_latest.mwprocapture
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash KERNELDIR=/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/build
cp ProCaptureLib_64.lib ProCaptureLib.o
touch .ProCaptureLib.o.cmd
make -C /nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/build M=/build/ProCaptureForLinux_1.3.4418/src modules
make[1]: Entering directory '/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/build'
make[2]: Entering directory '/build/ProCaptureForLinux_1.3.4418/src'
  CC [M]  sources/dma/mw-dma-mem.o
sources/dma/mw-dma-mem.c:7:10: fatal error: ospi/ospi.h: No such file or directory
    7 | #include "ospi/ospi.h"
      |          ^~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: sources/dma/mw-dma-mem.o] Error 1
make[3]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/ProCaptureForLinux_1.3.4418/src'
make[1]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/build'
make: *** [Makefile:33: all] Error 2</pre>
