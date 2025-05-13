From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan: fix static build
Date: Tue, 13 May 2025 00:19:44 +0000
Message-ID: <405270.c2874630868@nixpkgs.nixlore.dev>
In-Reply-To: <405270@nixpkgs.nixlore.dev>
References: <405270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405270#issuecomment-2874630868
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405270`

---
### `x86_64-linux`

  :fast_forward: 14 packages marked as broken and skipped:

- cudaPackages_11.cuda-samples
- tests.cuda.cudaPackages_11.cuda-samples
- tests.cuda.cudaPackages_11_0.cuda-samples
- tests.cuda.cudaPackages_11_1.cuda-samples
- tests.cuda.cudaPackages_11_2.cuda-samples
- tests.cuda.cudaPackages_11_3.cuda-samples
- tests.cuda.cudaPackages_11_4.cuda-samples
- tests.cuda.cudaPackages_11_5.cuda-samples
- tests.cuda.cudaPackages_11_6.cuda-samples
- tests.cuda.cudaPackages_11_8.cuda-samples
- tests.cuda.cudaPackages_12_0.cuda-samples
- tests.cuda.cudaPackages_12_1.cuda-samples
- tests.cuda.cudaPackages_12_2.cuda-samples
- tests.cuda.cudaPackages_12_3.cuda-samples

  :x: 4 packages failed to build:

- kzipmix
- qownnotes
- quickbms
- vessel

  :white_check_mark: 130 packages built:

- androidenv.androidPkgs.all.extras.extras-google-auto
- androidenv.androidPkgs.all.packages.cmake.v3_10_2
- androidenv.androidPkgs.all.packages.cmake.v3_6_4111459
- androidenv.androidPkgs.all.packages.emulator.v35_3_11
- androidenv.androidPkgs.all.packages.emulator.v35_3_12
- androidenv.androidPkgs.all.packages.emulator.v35_4_8
- androidenv.androidPkgs.all.packages.emulator.v35_4_9
- androidenv.androidPkgs.all.packages.emulator.v35_5_2
- androidenv.androidPkgs.all.packages.emulator.v35_5_3
- androidenv.androidPkgs.all.packages.emulator.v35_5_8
- androidenv.androidPkgs.all.packages.emulator.v35_6_2
- androidenv.androidPkgs.all.packages.ndk.v16_1_4479499 (androidenv.androidPkgs.all.packages.ndk-bundle.v16_1_4479499)
- androidenv.androidPkgs.all.packages.ndk.v17_2_4988734 (androidenv.androidPkgs.all.packages.ndk-bundle.v17_2_4988734)
- androidenv.androidPkgs.all.packages.ndk.v18_1_5063045 (androidenv.androidPkgs.all.packages.ndk-bundle.v18_1_5063045)
- androidenv.androidPkgs.all.packages.ndk.v19_0_5232133 (androidenv.androidPkgs.all.packages.ndk-bundle.v19_0_5232133)
- androidenv.androidPkgs.all.packages.ndk.v19_2_5345600 (androidenv.androidPkgs.all.packages.ndk-bundle.v19_2_5345600)
- androidenv.androidPkgs.all.packages.ndk.v20_0_5392854-rc2 (androidenv.androidPkgs.all.packages.ndk-bundle.v20_0_5392854-rc2)
- androidenv.androidPkgs.all.packages.ndk.v20_0_5471264-rc3 (androidenv.androidPkgs.all.packages.ndk-bundle.v20_0_5471264-rc3)
- androidenv.androidPkgs.all.packages.ndk.v20_0_5594570 (androidenv.androidPkgs.all.packages.ndk-bundle.v20_0_5594570)
- androidenv.androidPkgs.all.packages.ndk.v20_1_5948944 (androidenv.androidPkgs.all.packages.ndk-bundle.v20_1_5948944)
- androidenv.androidPkgs.all.packages.ndk.v21_0_6011959-rc2 (androidenv.androidPkgs.all.packages.ndk-bundle.v21_0_6011959-rc2)
- androidenv.androidPkgs.all.packages.ndk.v21_0_6113669 (androidenv.androidPkgs.all.packages.ndk-bundle.v21_0_6113669)
- androidenv.androidPkgs.all.packages.ndk.v21_1_6210238-rc1 (androidenv.androidPkgs.all.packages.ndk-bundle.v21_1_6210238-rc1)
- androidenv.androidPkgs.all.packages.ndk.v21_1_6273396-rc2 (androidenv.androidPkgs.all.packages.ndk-bundle.v21_1_6273396-rc2)
- androidenv.androidPkgs.all.packages.ndk.v21_1_6352462 (androidenv.androidPkgs.all.packages.ndk-bundle.v21_1_6352462)
- androidenv.androidPkgs.all.packages.ndk.v21_1_6363665-rc3 (androidenv.androidPkgs.all.packages.ndk-bundle.v21_1_6363665-rc3)
- androidenv.androidPkgs.all.packages.ndk.v21_2_6472646 (androidenv.androidPkgs.all.packages.ndk-bundle.v21_2_6472646)
- androidenv.androidPkgs.all.packages.ndk.v21_3_6528147 (androidenv.androidPkgs.all.packages.ndk-bundle.v21_3_6528147)
- androidenv.androidPkgs.all.packages.ndk.v21_4_7075529 (androidenv.androidPkgs.all.packages.ndk-bundle.v21_4_7075529)
- androidenv.androidPkgs.all.packages.ndk.v22_0_6917172-rc1 (androidenv.androidPkgs.all.packages.ndk-bundle.v22_0_6917172-rc1)
- androidenv.androidPkgs.all.packages.ndk.v22_0_7026061 (androidenv.androidPkgs.all.packages.ndk-bundle.v22_0_7026061)
- androidenv.androidPkgs.all.packages.ndk.v22_1_7171670 (androidenv.androidPkgs.all.packages.ndk-bundle.v22_1_7171670)
- androidenv.androidPkgs.all.packages.ndk.v23_0_7123448-rc1 (androidenv.androidPkgs.all.packages.ndk-bundle.v23_0_7123448-rc1)
- androidenv.androidPkgs.all.packages.ndk.v23_0_7196353-rc2 (androidenv.androidPkgs.all.packages.ndk-bundle.v23_0_7196353-rc2)
- androidenv.androidPkgs.all.packages.ndk.v23_0_7272597-rc3 (androidenv.androidPkgs.all.packages.ndk-bundle.v23_0_7272597-rc3)
- androidenv.androidPkgs.all.packages.ndk.v23_0_7344513-rc4 (androidenv.androidPkgs.all.packages.ndk-bundle.v23_0_7344513-rc4)
- androidenv.androidPkgs.all.packages.skiaparser.v5
- androidenv.androidPkgs.all.packages.skiaparser.v7
- biboumi
- botan2
- botan2.bin
- botan2.dev
- botan2.doc
- botan2.man
- botan3
- botan3.bin
- botan3.dev
- botan3.doc
- botan3.man
- brgenml1lpr
- chickenPackages_5.chickenEggs.botan
- clang_multi
- cmucl_binary
- cmucl_binary.doc
- cmucl_binary.man
- cnijfilter_2_80
- corectrl
- cups-brother-hl1110
- cups-brother-hl1210w
- cups-brother-hl2260d
- cups-brother-hl3140cw
- cups-brother-hll2340dw
- cups-brother-hll3230cdw
- dcp375cwlpr
- dcp9020cdwlpr
- driversi686Linux.amdvlk
- driversi686Linux.intel-media-driver
- driversi686Linux.intel-media-driver.dev
- driversi686Linux.intel-vaapi-driver
- driversi686Linux.libva-vdpau-driver
- driversi686Linux.libvdpau-va-gl
- mesa_i686 (driversi686Linux.mesa)
- driversi686Linux.mesa-demos
- mesa_i686.cross_tools (driversi686Linux.mesa.cross_tools)
- mesa_i686.debug (driversi686Linux.mesa.debug)
- mesa_i686.opencl (driversi686Linux.mesa.opencl)
- mesa_i686.spirv2dxil (driversi686Linux.mesa.spirv2dxil)
- driversi686Linux.vdpauinfo
- dropbox
- emiluaPlugins.botan
- esphome
- esphome.dist
- esptool
- esptool.dist
- fasm
- fasm.doc
- gcc_multi
- gcc_multi.info
- gcc_multi.man
- ikiwiki-full
- keepassxc
- mfcj470dwlpr
- mfcj6510dwlpr
- mfcl3770cdwlpr
- monotone
- openbugs
- openloco
- python312Packages.lxmf
- python312Packages.lxmf.dist
- python312Packages.nomadnet
- python312Packages.nomadnet.dist
- rns (python312Packages.rns)
- rns.dist (python312Packages.rns.dist)
- python313Packages.lxmf
- python313Packages.lxmf.dist
- python313Packages.nomadnet
- python313Packages.nomadnet.dist
- python313Packages.rns
- python313Packages.rns.dist
- qboot
- rehex
- rnp
- rnp.dev
- rnp.lib
- softhsm
- step-kms-plugin
- unigine-sanctuary
- unigine-tropics
- wine (winePackages.full, winePackages.stableFull)
- wine-staging (winePackages.stagingFull)
- wine-wayland (winePackages.waylandFull)
- winePackages.base (winePackages.stable)
- winePackages.minimal
- winePackages.staging
- winePackages.unstable
- winePackages.unstableFull
- winePackages.wayland
- zoom-us
- zsnes
- zsnes2
