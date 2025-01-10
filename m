From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.freetype-py: 2.1.0.post1 -> 2.3.0
Date: Fri, 10 Jan 2025 15:32:43 +0000
Message-ID: <372656.c2582971361@nixpkgs.nixlore.dev>
In-Reply-To: <372656@nixpkgs.nixlore.dev>
References: <372656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372656#issuecomment-2582971361
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 372656`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- fontbakery <https://gist.github.com/natsukium/0cf3c539e7643341744cd4f707f3b7ec> (python312Packages.fontbakery)
- python312Packages.notobuilder
- python312Packages.pyrender <https://gist.github.com/natsukium/e873c2d96a385cdb5a39171520fc4e3a>
- python313Packages.fontbakery <https://gist.github.com/natsukium/d604886f795d092ab062826c63d9e9a2>
- python313Packages.notobuilder
- python313Packages.pyrender <https://gist.github.com/natsukium/f6f8ccb78747b30c88eea522477c8929>

  :white_check_mark: 11 packages built:

- esphome
- napari (python312Packages.napari)
- plots
- python312Packages.diffenator2
- python312Packages.freetype-py
- python312Packages.napari-svg
- python312Packages.vispy
- python313Packages.diffenator2
- python313Packages.freetype-py
- python313Packages.napari-svg
- python313Packages.vispy

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- fontbakery <https://gist.github.com/natsukium/31d9c3ce3b1c8307d6dfd24033de28d0> (python312Packages.fontbakery)
- python312Packages.notobuilder
- python312Packages.pyrender <https://gist.github.com/natsukium/03c0f1356a5bf4727c059b7c2c34ab16>
- python313Packages.fontbakery <https://gist.github.com/natsukium/c90c342acc4ae61dd302a688a32b4795>
- python313Packages.notobuilder
- python313Packages.pyrender <https://gist.github.com/natsukium/2cb428b5cb0b58c1a7e51e101892ab12>

  :white_check_mark: 11 packages built:

- esphome
- napari (python312Packages.napari)
- plots
- python312Packages.diffenator2
- python312Packages.freetype-py
- python312Packages.napari-svg
- python312Packages.vispy
- python313Packages.diffenator2
- python313Packages.freetype-py
- python313Packages.napari-svg
- python313Packages.vispy

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- napari
- python312Packages.napari

  :x: 4 packages failed to build:

- fontbakery (python312Packages.fontbakery)
- python312Packages.notobuilder
- python313Packages.fontbakery
- python313Packages.notobuilder

  :white_check_mark: 10 packages built:

- esphome
- plots
- python312Packages.diffenator2
- python312Packages.freetype-py
- python312Packages.napari-svg
- python312Packages.vispy
- python313Packages.diffenator2
- python313Packages.freetype-py
- python313Packages.napari-svg
- python313Packages.vispy

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- napari
- python312Packages.napari

  :x: 4 packages failed to build:

- fontbakery <https://gist.github.com/natsukium/58a05383a298370163b6f434faea12fa> (python312Packages.fontbakery)
- python312Packages.notobuilder
- python313Packages.fontbakery
- python313Packages.notobuilder

  :white_check_mark: 10 packages built:

- esphome
- plots
- python312Packages.diffenator2
- python312Packages.freetype-py
- python312Packages.napari-svg
- python312Packages.vispy
- python313Packages.diffenator2
- python313Packages.freetype-py
- python313Packages.napari-svg
- python313Packages.vispy
