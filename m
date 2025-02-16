From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sun, 16 Feb 2025 12:40:11 +0000
Message-ID: <367695.c2661414214@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2661414214
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That issue seems to be fixed, but miopen still refuses to build:

```
-- Hip compiler flags:  -x hip       -D__HIP_PLATFORM_AMD__=1  -DUSE_PROF_API=1 --hip-link       -fno-offload-uniform-block
CMake Error at /nix/store/9zfnfgkpx3k2ixav9kbpiind9asmg6jm-composable_kernel-gfx1100-6.4.0-unstable-20241220/lib/cmake/composable_kernel/composable_kernelConfig.cmake:24 (include):
  include could not find requested file:

    /nix/store/9zfnfgkpx3k2ixav9kbpiind9asmg6jm-composable_kernel-gfx1100-6.4.0-unstable-20241220/lib/cmake/composable_kernel/composable_kerneldevice_mha_operationsTargets.cmake
Call Stack (most recent call first):
  CMakeLists.txt:330 (find_package)
```
