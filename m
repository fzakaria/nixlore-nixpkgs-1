From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jxrlib: 1.1 -> 1.2~git20170615.f752187-5.2, fix warning flags for GCC 14; colmap: unpin Boost
Date: Sat, 28 Dec 2024 15:08:02 +0000
Message-ID: <359356.c2564356199@nixpkgs.nixlore.dev>
In-Reply-To: <359356@nixpkgs.nixlore.dev>
References: <359356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359356#issuecomment-2564356199
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s actually that they’re marked as insecure (via FreeImage).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 359356`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- deepin.deepin-screen-recorder

  :x: 14 packages failed to build:

- arrayfire
- cudaPackages_11.cuda-samples (tests.cuda.cudaPackages_11.cuda-samples ,tests.cuda.cudaPackages_11_8.cuda-samples)
- deepin.deepin-camera
- tests.cuda.cudaPackages_11_0.cuda-samples
- tests.cuda.cudaPackages_11_1.cuda-samples
- tests.cuda.cudaPackages_11_2.cuda-samples
- tests.cuda.cudaPackages_11_3.cuda-samples
- tests.cuda.cudaPackages_11_4.cuda-samples
- tests.cuda.cudaPackages_11_5.cuda-samples
- tests.cuda.cudaPackages_11_6.cuda-samples
- tests.cuda.cudaPackages_12_0.cuda-samples
- tests.cuda.cudaPackages_12_1.cuda-samples
- tests.cuda.cudaPackages_12_2.cuda-samples
- tests.cuda.cudaPackages_12_3.cuda-samples

  :white_check_mark: 19 packages built:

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
- jxrlib
- kew
- perceptualdiff
- pgf_graphics
- posterazor
- rucksack
- slade
- sladeUnstable
- trenchbroom
