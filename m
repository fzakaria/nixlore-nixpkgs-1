From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.boltons: 24.0.0 -> 24.1.0
Date: Sat, 23 Nov 2024 19:20:20 +0000
Message-ID: <353260.c2495627371@nixpkgs.nixlore.dev>
In-Reply-To: <353260@nixpkgs.nixlore.dev>
References: <353260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353260#issuecomment-2495627371
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 353260`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tts

  :x: 7 packages failed to build:

- python311Packages.conda
- python311Packages.conda-libmamba-solver
- python312Packages.conda
- python312Packages.conda-libmamba-solver
- tahoe-lafs <https://gist.github.com/natsukium/a1ce5a84ffa633f12933d16a02a4606a>
- tahoe-lafs.doc <https://gist.github.com/natsukium/7cafe0e111c72ed379433b643b506aad>
- tahoe-lafs.info <https://gist.github.com/natsukium/147fcac609bc3877d6993ab2ca6d2518>

  :white_check_mark: 19 packages built:

- dinghy (python312Packages.dinghy)
- eliot-tree
- ghdorker
- python311Packages.boltons
- python311Packages.cltk
- python311Packages.dinghy
- python311Packages.eliot
- python311Packages.face
- python311Packages.glom
- python311Packages.k-diffusion
- python311Packages.torchsde
- python312Packages.boltons
- python312Packages.eliot
- python312Packages.face
- python312Packages.glom
- python312Packages.k-diffusion
- python312Packages.torchsde
- route-detect
- semgrep

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tts

  :x: 7 packages failed to build:

- python311Packages.conda
- python311Packages.conda-libmamba-solver
- python312Packages.conda
- python312Packages.conda-libmamba-solver
- tahoe-lafs <https://gist.github.com/natsukium/472d3fb444e6b4e79cbcc9559d625b38>
- tahoe-lafs.doc <https://gist.github.com/natsukium/b2a14368dd134b021ce8d1fe814f81b6>
- tahoe-lafs.info <https://gist.github.com/natsukium/d1f733c6acfa73f9ec24ac559ca319ad>

  :white_check_mark: 19 packages built:

- dinghy (python312Packages.dinghy)
- eliot-tree
- ghdorker
- python311Packages.boltons
- python311Packages.cltk
- python311Packages.dinghy
- python311Packages.eliot
- python311Packages.face
- python311Packages.glom
- python311Packages.k-diffusion
- python311Packages.torchsde
- python312Packages.boltons
- python312Packages.eliot
- python312Packages.face
- python312Packages.glom
- python312Packages.k-diffusion
- python312Packages.torchsde
- route-detect
- semgrep

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python311Packages.conda
- python311Packages.conda-libmamba-solver
- python312Packages.conda
- python312Packages.conda-libmamba-solver

  :white_check_mark: 19 packages built:

- dinghy (python312Packages.dinghy)
- eliot-tree
- ghdorker
- python311Packages.boltons
- python311Packages.cltk
- python311Packages.dinghy
- python311Packages.eliot
- python311Packages.face
- python311Packages.glom
- python311Packages.k-diffusion
- python311Packages.torchsde
- python312Packages.boltons
- python312Packages.eliot
- python312Packages.face
- python312Packages.glom
- python312Packages.k-diffusion
- python312Packages.torchsde
- route-detect
- semgrep

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python311Packages.cltk
- python311Packages.k-diffusion
- python312Packages.k-diffusion
- tts

  :x: 4 packages failed to build:

- python311Packages.conda
- python311Packages.conda-libmamba-solver
- python312Packages.conda
- python312Packages.conda-libmamba-solver

  :white_check_mark: 16 packages built:

- dinghy (python312Packages.dinghy)
- eliot-tree
- ghdorker
- python311Packages.boltons
- python311Packages.dinghy
- python311Packages.eliot
- python311Packages.face
- python311Packages.glom
- python311Packages.torchsde
- python312Packages.boltons
- python312Packages.eliot
- python312Packages.face
- python312Packages.glom
- python312Packages.torchsde
- route-detect
- semgrep
