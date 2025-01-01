From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] freeimage: unstable-2021-11-01 -> 3.18.0-unstable-2024-04-18
Date: Wed, 01 Jan 2025 18:45:44 +0000
Message-ID: <369766.r2526913798@nixpkgs.nixlore.dev>
In-Reply-To: <369766@nixpkgs.nixlore.dev>
References: <369766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369766#pullrequestreview-2526913798
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I love starting the year with an update of the vulnerabilities of freeimage :upside_down_face:

Changes looks good to me, it builds fine. No new failures from what I can see.

Feel free to merge once the Darwin stuff is figured out :) .

> cc @LeSuisse who I think wanted to try and get rid of this at some point (but I dunno if that’s practical right now or not).

Yeah but it is still better than we have right now so I do not see a reason to not merge this change.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369766`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- deepin.deepin-screen-recorder

  :x: 4 packages failed to build:

- arrayfire
- colmapWithCuda
- cudaPackages_11.cuda-samples
- deepin.deepin-camera

  :white_check_mark: 19 packages built:

- colmap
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

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
