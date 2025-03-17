From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] freeimage: unstable-2021-11-01 -> 3.18.0-unstable-2024-04-18
Date: Mon, 17 Mar 2025 07:59:05 +0000
Message-ID: <369766.c2728500283@nixpkgs.nixlore.dev>
In-Reply-To: <369766@nixpkgs.nixlore.dev>
References: <369766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369766#issuecomment-2728500283
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --extra-nixpkgs-config '{ permittedInsecurePackages = [ "freeimage-unstable-2024-04-18" ]; }'`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- deepin.deepin-screen-recorder

  :x: 3 packages failed to build:

- arrayfire
- cudaPackages_11.cuda-samples
- deepin.deepin-camera

  :white_check_mark: 20 packages built:

- colmap
- colmapWithCuda
- deepin.deepin-album
- deepin.deepin-image-viewer
- deepin.image-editor
- emulationstation
- emulationstation-de
- forge
- freeimage
- gamecube-tools
- kew
- perceptualdiff
- pgf_graphics
- posterazor
- rucksack
- sbclPackages.cl-freeimage
- sbclPackages.clinch-freeimage
- slade
- sladeUnstable
- trenchbroom

### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- deepin.deepin-screen-recorder

  :x: 2 packages failed to build:

- arrayfire
- deepin.deepin-camera

  :white_check_mark: 18 packages built:

- colmap
- colmapWithCuda
- deepin.deepin-album
- deepin.deepin-image-viewer
- deepin.image-editor
- emulationstation
- emulationstation-de
- forge
- freeimage
- gamecube-tools
- kew
- perceptualdiff
- pgf_graphics
- posterazor
- sbclPackages.cl-freeimage
- sbclPackages.clinch-freeimage
- slade
- sladeUnstable

### `x86_64-darwin`

  :x: 2 packages failed to build:

- sbclPackages.cl-freeimage
- sbclPackages.clinch-freeimage

  :white_check_mark: 3 packages built:

- freeimage
- gamecube-tools
- perceptualdiff

### `aarch64-darwin`

  :x: 2 packages failed to build:

- sbclPackages.cl-freeimage
- sbclPackages.clinch-freeimage

  :white_check_mark: 3 packages built:

- freeimage
- gamecube-tools
- perceptualdiff
