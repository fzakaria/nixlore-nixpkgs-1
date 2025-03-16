From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: 3.9.1 -> 3.11.1, poselib: init at 2.0.4
Date: Sun, 16 Mar 2025 18:21:36 +0000
Message-ID: <390412.c2727577864@nixpkgs.nixlore.dev>
In-Reply-To: <390412@nixpkgs.nixlore.dev>
References: <390412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390412#issuecomment-2727577864
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I touched freeimage to fix that so now it can build.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --extra-nixpkgs-config '{ permittedInsecurePackages = [ "freeimage-unstable-2021-11-01" ]; }'`

### `x86_64-darwin`

  :x: 2 packages failed to build:

- sbclPackages.cl-freeimage
- sbclPackages.clinch-freeimage

  :white_check_mark: 5 packages built:

- colmap
- freeimage
- gamecube-tools
- perceptualdiff
- poselib

### `aarch64-darwin`

  :x: 2 packages failed to build:

- sbclPackages.cl-freeimage
- sbclPackages.clinch-freeimage

  :white_check_mark: 5 packages built:

- colmap
- freeimage
- gamecube-tools
- perceptualdiff
- poselib

### `x86_64-linux`

  :x: 5 packages failed to build:

- arrayfire
- cudaPackages_11.cuda-samples
- emulationstation-de
- forge
- trenchbroom

  :white_check_mark: 15 packages built:

- colmap
- colmapWithCuda
- emulationstation
- freeimage
- gamecube-tools
- kew
- perceptualdiff
- pgf_graphics
- poselib
- posterazor
- rucksack
- sbclPackages.cl-freeimage
- sbclPackages.clinch-freeimage
- slade
- sladeUnstable

### `aarch64-linux`

  :x: 3 packages failed to build:

- arrayfire
- emulationstation-de
- forge

  :white_check_mark: 14 packages built:

- colmap
- colmapWithCuda
- emulationstation
- freeimage
- gamecube-tools
- kew
- perceptualdiff
- pgf_graphics
- poselib
- posterazor
- sbclPackages.cl-freeimage
- sbclPackages.clinch-freeimage
- slade
- sladeUnstable
