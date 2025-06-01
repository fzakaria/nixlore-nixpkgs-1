From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] newlib: Apply patch to fix targeting MIPS
Date: Sun, 01 Jun 2025 07:55:25 +0000
Message-ID: <407734.c2926761286@nixpkgs.nixlore.dev>
In-Reply-To: <407734@nixpkgs.nixlore.dev>
References: <407734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407734#issuecomment-2926761286
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407734`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- gnuk

  :white_check_mark: 5 packages built:

- armTrustedFirmwareTools
- fusee-launcher
- newlib
- newlib-nano
- spike

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- gnuk

  :x: 2 packages failed to build:

- newlib
- newlib-nano

  :white_check_mark: 40 packages built:

- armTrustedFirmwareAllwinner
- armTrustedFirmwareAllwinnerH6
- armTrustedFirmwareAllwinnerH616
- armTrustedFirmwareQemu
- armTrustedFirmwareRK3328
- armTrustedFirmwareRK3399
- armTrustedFirmwareRK3568
- armTrustedFirmwareRK3588
- armTrustedFirmwareS905
- armTrustedFirmwareTools
- fusee-launcher
- spike
- ubootBananaPim64
- ubootCM3588NAS
- ubootNanoPCT4
- ubootNanoPCT6
- ubootOdroidC2
- ubootOlimexA64Olinuxino
- ubootOlimexA64Teres1
- ubootOrangePi3
- ubootOrangePi5
- ubootOrangePi5Plus
- ubootOrangePiZero2
- ubootOrangePiZero3
- ubootOrangePiZeroPlus2H5
- ubootPine64
- ubootPine64LTS
- ubootPinebook
- ubootPinebookPro
- ubootQuartz64B
- ubootROCPCRK3399
- ubootRock4CPlus
- ubootRock5ModelB
- ubootRock64
- ubootRock64v2
- ubootRockPi4
- ubootRockPiE
- ubootRockPro64
- ubootSopine
- ubootTuringRK1

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- armTrustedFirmwareTools
- newlib
- newlib-nano

  :white_check_mark: 1 package built:

- fusee-launcher

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- armTrustedFirmwareTools
- newlib
- newlib-nano

  :white_check_mark: 1 package built:

- fusee-launcher

---

failures do not seem to be regressions.
