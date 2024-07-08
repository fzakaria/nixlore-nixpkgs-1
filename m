From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCL doesn't work with Nvidia
Date: Mon, 08 Jul 2024 10:23:42 +0000
Message-ID: <325378.c2213626346@nixpkgs.nixlore.dev>
In-Reply-To: <325378@nixpkgs.nixlore.dev>
References: <325378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325378#issuecomment-2213626346
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No luck, `clinfo` still outputs 0 platforms. Here is my `/proc/cmdline` for reference:
```
❯ cat /proc/cmdline
init=/nix/store/kqd6ca16w7gyrm77vzqjrds0li0sjz0y-nixos-system-diniamo-PC-24.11.20240703.9f4128e/init nvidia.NVreg_UsePageAttributeTable=1 nvidia.NVreg_InitializeSystemMemoryAllocations=0 nvidia.NVreg_EnableStreamMemOPs=1 nvidia.NVreg_RegistryDwords=__REGISTRYDWORDS nvidia.NVreg_EnableGpuFirmware=0 quiet splash systemd.unified_cgroup_hierarchy=0 loglevel=4 nvidia-drm.modeset=1 nvidia.NVreg_PreserveVideoMemoryAllocations=1 vt.default_red=0x24,0xed,0xa6,0xee,0x8a,0xc6,0x8b,0xca,0x49,0xed,0xa6,0xee,0x8a,0xc6,0x8b,0xf4 vt.default_grn=0x27,0x87,0xda,0xd4,0xad,0xa0,0xd5,0xd3,0x4d,0x87,0xda,0xd4,0xad,0xa0,0xd5,0xdb vt.default_blu=0x3a,0x96,0x95,0x9f,0xf4,0xf6,0xca,0xf5,0x64,0x96,0x95,0x9f,0xf4,0xf6,0xca,0xd6
```
