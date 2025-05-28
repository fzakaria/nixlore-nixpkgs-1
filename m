From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `linuxKernel.packages.linux_6_15.nvidia_x11_latest_open`
Date: Wed, 28 May 2025 18:32:55 +0000
Message-ID: <411829.c2917256554@nixpkgs.nixlore.dev>
In-Reply-To: <411829@nixpkgs.nixlore.dev>
References: <411829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411829#issuecomment-2917256554
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build log of beta driver:
```console
error: builder for '/nix/store/68ci1n9q50y8ppr4j53lb1a5w11avjdb-nvidia-x11-575.51.02-6.15.drv' failed with exit code 2;
       last 25 log lines:
       >    32 | #include "nv-platform.h"
       >       |          ^~~~~~~~~~~~~~~
       > compilation terminated.
       > nvidia/nv.c:30:10: fatal error: nv-firmware.h: No such file or directory
       >    30 | #include "nv-firmware.h"
       >       |          ^~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: nvidia/nv-platform.o] Error 1
       > make[4]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: nvidia/nv.o] Error 1
       > nvidia/nv-dmabuf.c:24:10: fatal error: nv-dmabuf.h: No such file or directory
       >    24 | #include "nv-dmabuf.h"
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: nvidia/nv-dmabuf.o] Error 1
       > nvidia/nv-pci.c:25:10: fatal error: nv-pci-types.h: No such file or directory
       >    25 | #include "nv-pci-types.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: nvidia/nv-pci.o] Error 1
       > make[3]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:2003: .] Error 2
       > make[2]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-575.51.02/kernel'
       > make[1]: *** [Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source'
       > make: *** [Makefile:140: modules] Error 2
       For full logs, run:
         nix log /nix/store/68ci1n9q50y8ppr4j53lb1a5w11avjdb-nvidia-x11-575.51.02-6.15.drv
```

[log.txt](https://github.com/user-attachments/files/20493436/log.txt)
