From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] linuxPackages: use pname and version instead of name
Date: Wed, 14 Jan 2026 21:31:01 +0000
Message-ID: <365953.c3751804782@nixpkgs.nixlore.dev>
In-Reply-To: <365953@nixpkgs.nixlore.dev>
References: <365953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365953#issuecomment-3751804782
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 365953 --package linuxPackages.systemtap --package linuxPackages.system76-acpi --package linuxPackages.rtl8189fs --package linuxPackages.system76-io --package linuxPackages.bbswitch --package linuxPackages.ixgbevf --package linuxPackages.ena --package linuxPackages.nvidiabl --package linuxPackages.nvidia_x11 --package linuxPackages.ajantv2 --package linuxPackages.isgx --package linuxPackages.system76 --package linuxPackages.liquidtux --package linuxPackages.asus-ec-sensors --package linuxPackages.usbip --package linuxPackages.facetimehd --package linuxPackages.jool --package linuxPackages.rtl8189es --package linuxPackages.ndiswrapper --package linuxPackages.broadcom_sta --package linuxPackages.shufflecake --package linuxPackages.r8168 --package linuxPackages.it87 --package linuxPackages.sheep-net --package linuxPackages.virtio_vmmci --package linuxPackages.tp_smapi`
Commit: `9f803160ebca08fde250d1f3fc2df1409f9cf579`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- linuxPackages.nvidia_x11
- linuxPackages.nvidia_x11.bin (linuxPackages.nvidia_x11.bin.bin, linuxPackages.nvidia_x11.bin.firmware, linuxPackages.nvidia_x11.bin.lib32)
- linuxPackages.nvidia_x11.firmware (linuxPackages.nvidia_x11.firmware.bin, linuxPackages.nvidia_x11.firmware.firmware, linuxPackages.nvidia_x11.firmware.lib32)
- linuxPackages.nvidia_x11.lib32 (linuxPackages.nvidia_x11.lib32.bin, linuxPackages.nvidia_x11.lib32.firmware, linuxPackages.nvidia_x11.lib32.lib32)

  :white_check_mark: 21 packages built:

- linuxPackages.ajantv2
- linuxPackages.asus-ec-sensors
- linuxPackages.bbswitch
- linuxPackages.ena
- linuxPackages.facetimehd
- linuxPackages.it87
- linuxPackages.jool
- linuxPackages.liquidtux
- linuxPackages.r8168
- linuxPackages.rtl8189es
- linuxPackages.rtl8189fs
- linuxPackages.sheep-net
- linuxPackages.shufflecake
- linuxPackages.shufflecake.bin (linuxPackages.shufflecake.bin.bin)
- linuxPackages.system76
- linuxPackages.system76-acpi
- linuxPackages.system76-io
- linuxPackages.systemtap
- linuxPackages.tp_smapi
- linuxPackages.usbip
- linuxPackages.virtio_vmmci
