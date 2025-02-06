From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.numpydoc: cleanup and skip failing tests
Date: Thu, 06 Feb 2025 23:09:12 +0000
Message-ID: <379945.c2641322601@nixpkgs.nixlore.dev>
In-Reply-To: <379945@nixpkgs.nixlore.dev>
References: <379945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379945#issuecomment-2641322601
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 379945`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- deeptools
- deeptools.dist
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)

  :white_check_mark: 8 packages built:

- python312Packages.numpydoc
- python312Packages.numpydoc.dist
- spyder (python312Packages.spyder)
- spyder.dist (python312Packages.spyder.dist)
- python313Packages.numpydoc
- python313Packages.numpydoc.dist
- python313Packages.spyder
- python313Packages.spyder.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- deeptools
- deeptools.dist
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)

  :white_check_mark: 8 packages built:

- python312Packages.numpydoc
- python312Packages.numpydoc.dist
- spyder (python312Packages.spyder)
- spyder.dist (python312Packages.spyder.dist)
- python313Packages.numpydoc
- python313Packages.numpydoc.dist
- python313Packages.spyder
- python313Packages.spyder.dist

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- napari
- napari.dist
- python312Packages.napari
- python312Packages.napari.dist

  :x: 2 packages failed to build:

- deeptools
- deeptools.dist

  :white_check_mark: 4 packages built:

- python312Packages.numpydoc
- python312Packages.numpydoc.dist
- python313Packages.numpydoc
- python313Packages.numpydoc.dist

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- napari
- napari.dist
- python312Packages.napari
- python312Packages.napari.dist

  :x: 2 packages failed to build:

- deeptools
- deeptools.dist

  :white_check_mark: 4 packages built:

- python312Packages.numpydoc
- python312Packages.numpydoc.dist
- python313Packages.numpydoc
- python313Packages.numpydoc.dist
