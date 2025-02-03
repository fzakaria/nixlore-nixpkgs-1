From: "lfdominguez" <lfdominguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia open driver: build fails, missing pkg-config
Date: Mon, 03 Feb 2025 00:41:38 +0000
Message-ID: <378971.c2629661200@nixpkgs.nixlore.dev>
In-Reply-To: <378971@nixpkgs.nixlore.dev>
References: <378971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378971#issuecomment-2629661200
X-GitHub-Login: lfdominguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full Log
```
building the system configuration...
warning: Git tree '/home/luis/Work/Personal/NixBuild' is dirty
trace: with ccache: ollama
nvidia-open> Running phase: unpackPhase
nvidia-open> unpacking source archive /nix/store/8m37ha6bpk4z7madwg7r7p3knxgpq0ck-source
nvidia-open> source root is source
nvidia-open> Running phase: patchPhase
nvidia-open> Running phase: configurePhase
nvidia-open> no configure script, doing nothing
nvidia-open> Running phase: buildPhase
nvidia-open> build flags: -j12 SHELL=/nix/store/gwgqdl0242ymlikq9s9s62gkp5cvyal3-bash-5.2p37/bin/bash CC=/nix/store/ypfl34dscv38jdf60jpxj273kqnnhsqh-clang-wrapper-19.1.7/bin/cc HOSTCC=/nix/store/888bkaqdpfpx72dd8bdc69qsqlgbhcvf-gcc-wrapper-13.3.0/bin/cc HOSTLD=/nix/store/qlzvmgr8w9prdlyys7irqf86p7bndf5b-binutils-wrapper-2.43.1/bin/ld ARCH=x86_64 LLVM=1 LLVM_IAS=1 CC=/nix/store/ypfl34dscv38jdf60jpxj273kqnnhsqh-clang-wrapper-19.1.7/bin/clang LD=/nix/store/myna942saa64j18h1yb4vshrcpwbvi9b-lld-19.1.7/bin/ld.lld HOSTLD=/nix/store/myna942saa64j18h1yb4vshrcpwbvi9b-lld-19.1.7/bin/ld.lld AR=/nix/store/j79cz46m5dq933qia6q9mcyyag04vwc1-llvm-19.1.7/bin/llvm-ar HOSTAR=/nix/store/j79cz46m5dq933qia6q9mcyyag04vwc1-llvm-19.1.7/bin/llvm-ar NM=/nix/store/j79cz46m5dq933qia6q9mcyyag04vwc1-llvm-19.1.7/bin/llvm-nm STRIP=/nix/store/j79cz46m5dq933qia6q9mcyyag04vwc1-llvm-19.1.7/bin/llvm-strip OBJCOPY=/nix/store/j79cz46m5dq933qia6q9mcyyag04vwc1-llvm-19.1.7/bin/llvm-objcopy OBJDUMP=/nix/store/j79cz46m5dq933qia6q9mcyyag04vwc1-llvm-19.1.7/bin/llvm-objdump READELF=/nix/store/j79cz46m5dq933qia6q9mcyyag04vwc1-llvm-19.1.7/bin/llvm-readelf HOSTCC=/nix/store/ypfl34dscv38jdf60jpxj273kqnnhsqh-clang-wrapper-19.1.7/bin/clang HOSTCXX=/nix/store/ypfl34dscv38jdf60jpxj273kqnnhsqh-clang-wrapper-19.1.7/bin/clang++ KBUILD_OUTPUT=/nix/store/v41lp85ksq1rqrkwpxr5n262661hgdwh-linux-6.13.0-dev/lib/modules/6.13.0-cachyos/build SYSSRC=/nix/store/v41lp85ksq1rqrkwpxr5n262661hgdwh-linux-6.13.0-dev/lib/modules/6.13.0-cachyos/source SYSOUT=/nix/store/v41lp85ksq1rqrkwpxr5n262661hgdwh-linux-6.13.0-dev/lib/modules/6.13.0-cachyos/build MODLIB=\$\(out\)/lib/modules/6.13.0-cachyos TARGET_ARCH=x86_64
nvidia-open> /nix/store/gwgqdl0242ymlikq9s9s62gkp5cvyal3-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
nvidia-open>    CC           nvidia-persistenced.c
nvidia-open>    CC           command_server.c
nvidia-open>    CC           options.c
nvidia-open>    CC           nvidia-syslog-utils.c
nvidia-open>    CC           nvpd_rpc_server.c
nvidia-open>    CC           common-utils/nvgetopt.c
nvidia-open>    CC           nvidia-numa.c
nvidia-open>    CC           common-utils/msg.c
nvidia-open>    CC           nvpd_rpc_xdr.c
nvidia-open>    HOST_CC      gen-manpage-opts.c
nvidia-open>    HOST_CC      common-utils/gen-manpage-opts-helper.c
nvidia-open>    CC           common-utils/common-utils.c
nvidia-open> In file included from nvpd_rpc_server.c:6:
nvidia-open> ./nvpd_rpc.h:9:10: fatal error: 'rpc/rpc.h' file not found
nvidia-open> In file included from In file included from nvidia-persistenced.coptions.c::2828:
nvidia-open> :
nvidia-open> In file included from In file included from /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/dlfcn.h/nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/errno.h::2225:
nvidia-open> :
nvidia-open> /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/features.h/nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/features.h::197197:    :393 | :# i:n cluwarning: In file included from warning: dcommand_server.ce:"_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-W#warnings] "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-W#warnings]29<r:
nvidia-open> pIn file included from
nvidia-open> /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/stdlib.h
nvidia-open> c:/26r:
nvidia-open> pIn file included from c/nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/bits/libc-header-start.h.:h33>:
nvidia-open> 
nvidia-open> /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/features.h      :| 197:         ^~~~~~~~~~~3
nvidia-open> : warning: "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-W#warnings]
nvidia-open>     197197 |  | ##  wwaarrnniinngg  ""__BBSSDD__SSOOUU  R197CR | C#E  Ewa aanrndnd i_nSg V_ ISVD"I__DS_OBSUORSUDCR_ECSE O aUraRreCe E dd eeappnrreecdca ta_etSdeV,dI, D u_uSssOee  _U_DREDCFEEAF UAaLUrTLe_TS O_dUSReOCpUErR"eCcE
nvidia-open> "      a| t
nvidia-open> e      d|   ^,
nvidia-open>    ^u
nvidia-open> se _DEFAULT_SOURCE"
nvidia-open>       |   ^
nvidia-open> In file included from nvpd_rpc_xdr.c:6:
nvidia-open> ./nvpd_rpc.h:9:10: fatal error: 'rpc/rpc.h' file not found
nvidia-open>     9 | #include <rpc/rpc.h>
nvidia-open>       |          ^~~~~~~~~~~
nvidia-open> In file included from common-utils/gen-manpage-opts-helper.c:23:
nvidia-open> In file included from /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/stdio.h:28:
nvidia-open> In file included from /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/bits/libc-header-start.h:33:
nvidia-open> /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/features.h:197:3: warning: "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-W#warnings]
nvidia-open>   197 | # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOUIn file included from Rnvidia-syslog-utils.cC:E28":
nvidia-open> In file included from
nvidia-open> ./nvidia-syslog-utils.h      :| 31:
nvidia-open>   ^In file included from
nvidia-open> /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/syslog.h:1:
nvidia-open> In file included from /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/sys/syslog.h:35:
nvidia-open> /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/features.h:197:3: warning: "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-W#warnings]
nvidia-open>   197 | # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
nvidia-open>       |   ^
nvidia-open> 1 error generated.
nvidia-open> In file included from gen-manpage-opts.c:23:
nvidia-open> In file included from /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/stdlib.h:26:
nvidia-open> In file included from /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/bits/libc-header-start.h:33:
nvidia-open> /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/features.h:197:3: warning: "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-W#warnings]
nvidia-open> In file included from common-utils/nvgetopt.c:27  :
nvidia-open> 197In file included from  | /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/stdio.h#: 28w:
nvidia-open> aIn file included from r/nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/bits/libc-header-start.hn:i33n:
nvidia-open> g /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/features.h:"197_:B3S:D _SOwarning: URC"_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-W#warnings]E
nvidia-open> and _SVID_SOURC  E197  | a#r ew adrenpirnegc at"e_dB,S Du_sSeO U_RDCEEF AaUnLdT __SSOVUIRDC_ES"OU
nvidia-open> R      C| E   ^a
nvidia-open> re deprecated, use _DEFAULT_SOURCE"
nvidia-open>       |   ^
nvidia-open> In file included from common-utils/msg.c:25:
nvidia-open> In file included from /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/stdio.h:28:
nvidia-open> In file included from /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/bits/libc-header-start.h:33:
nvidia-open> /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/features.h:197:3: warning: "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-W#warnings]
nvidia-open>   197 | # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
nvidia-open>       |   ^
nvidia-open> make: *** [Makefile:144: _out/Linux_x86_64/nvpd_rpc_xdr.o] Error 1
nvidia-open> make: *** Waiting for unfinished jobs....
nvidia-open> In file included from common-utils/common-utils.c:24:
nvidia-open> In file included from /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/stdio.h:28:
nvidia-open> In file included from /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/bits/libc-header-start.h:33:
nvidia-open> /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/features.h:197:3: warning: "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-W#warnings]
nvidia-open>   197 | # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
nvidia-open>       |   ^
nvidia-open> In file included from nvidia-numa.c:28:
nvidia-open> In file included from /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/dirent.h:25:
nvidia-open> /nix/store/lcxvgkg659vbvdq86mhxa599wn48f35c-glibc-2.40-36-dev/include/features.h:197:3: warning: "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-W#warnings]
nvidia-open>   197 | # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
nvidia-open>       |   ^
nvidia-open> In file included from command_server.c:34:
nvidia-open> In file included from ./nvidia-persistenced.h:33:
nvidia-open> ./nvpd_rpc.h:9:10: fatal error: 'rpc/rpc.h' file not found
nvidia-open>     9 | #include <rpc/rpc.h>
nvidia-open>       |          ^~~~~~~~~~~
nvidia-open> 1 warning generated.
nvidia-open> 1 warning and 1 error generated.
nvidia-open> make: *** [Makefile:144: _out/Linux_x86_64/command_server.o] Error 1
nvidia-open> 1 error generated.
nvidia-open> In file included from options.c:39:
nvidia-open> In file included from ./nvidia-persistenced.h:33:
nvidia-open> ./nvpd_rpc.h:9:10: fatal error: 'rpc/rpc.h' file not found
nvidia-open>     9 | #include <rpc/rpc.h>
nvidia-open>       |          ^~~~~~~~~~~
nvidia-open> make: *** [Makefile:144: _out/Linux_x86_64/nvpd_rpc_server.o] Error 1
nvidia-open> 1 warning and 1 error generated.
nvidia-open> 1 warning generated.
nvidia-open> In file included from nvidia-persistenced.c:42:
nvidia-open> In file included from ./nvidia-persistenced.h:33:
nvidia-open> ./nvpd_rpc.h:9:10: fatal error: 'rpc/rpc.h' file not found
nvidia-open>     9 | #include <rpc/rpc.h>
nvidia-open>       |          ^~~~~~~~~~~
nvidia-open> make: *** [Makefile:144: _out/Linux_x86_64/options.o] Error 1
nvidia-open> 1 warning and 1 error generated.
nvidia-open> In file included from nvidia-numa.c:42:
nvidia-open> In file included from ./nvidia-numa.h:26:
nvidia-open> ./nvpd_rpc.h:9:10: fatal error: 'rpc/rpc.h' file not found
nvidia-open>     9 | #include <rpc/rpc.h>
nvidia-open>       |          ^~~~~~~~~~~
nvidia-open> make: *** [Makefile:144: _out/Linux_x86_64/nvidia-persistenced.o] Error 1
nvidia-open> 1 warning generated.
nvidia-open> 1 warning and 1 error generated.
nvidia-open> make: *** [Makefile:144: _out/Linux_x86_64/nvidia-numa.o] Error 1
nvidia-open> 1 warning generated.
nvidia-open> 1 warning generated.
nvidia-open> 1 warning generated.
error: builder for '/nix/store/vmhlw6iczqf32ws16jrl2bnbic9f9q14-nvidia-open-6.13.0-570.86.16.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/q775v59115fkib8ap0iy4crbbfnm2qq9-linux-6.13.0-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vvsvvmk1n3989phsbdhxvi5k733kvyy5-nixos-system-lenovo-24.11.20250201.f668777.drv' failed to build
```
