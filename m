From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: 2024.10 -> 2025.01
Date: Fri, 17 Jan 2025 09:35:20 +0000
Message-ID: <374482.c2597813955@nixpkgs.nixlore.dev>
In-Reply-To: <374482@nixpkgs.nixlore.dev>
References: <374482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374482#issuecomment-2597813955
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to disable 2 ARMv6 targets since the build environment seems to be broken. There was no `HOST_ARCH` defined.

Rest of the targets built fine:

```bash
at 17:32:06 ❯ ls result
ubootA20OlinuxinoLime       ubootClearfog     ubootNanoPCT4            ubootOlimexA64Teres1  ubootOrangePiZero         ubootPine64LTS         ubootQemuX86             ubootRock4CPlus   ubootRockPro64    ubootUtilite
ubootA20OlinuxinoLime2EMMC  ubootCM3588NAS    ubootNanoPCT6            ubootOrangePi3        ubootOrangePiZero2        ubootPinebook          ubootRaspberryPi2        ubootRock5ModelB  ubootROCPCRK3399  ubootWandboard
ubootAmx335xEVM             ubootCubieboard2  ubootNovena              ubootOrangePi3B       ubootOrangePiZero3        ubootPinebookPro       ubootRaspberryPi3_32bit  ubootRock64       ubootSheevaplug
ubootBananaPi               ubootGuruplug     ubootOdroidC2            ubootOrangePi5        ubootOrangePiZeroPlus2H5  ubootQemuAarch64       ubootRaspberryPi3_64bit  ubootRock64v2     ubootSopine
ubootBananaPim3             ubootJetsonTK1    ubootOdroidXU3           ubootOrangePi5Plus    ubootPcduino3Nano         ubootQemuArm           ubootRaspberryPi4_32bit  ubootRockPi4      ubootTools
ubootBananaPim64            ubootLibreTechCC  ubootOlimexA64Olinuxino  ubootOrangePiPc       ubootPine64               ubootQemuRiscv64Smode  ubootRaspberryPi4_64bit  ubootRockPiE      ubootTuringRK1
```

@jmbaur did you encounter ARMv6 building issue when updating to 2024.10?
