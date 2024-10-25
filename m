From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Fri, 25 Oct 2024 09:06:42 +0000
Message-ID: <345954.c2437277177@nixpkgs.nixlore.dev>
In-Reply-To: <345954@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#issuecomment-2437277177
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 345954`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist

  :white_check_mark: 39 packages built:

- gfal2
- gfal2-util (python311Packages.gfal2-util)
- gfal2-util.dist (python311Packages.gfal2-util.dist)
- hepmc3
- herwig
- ns-3
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.fsspec-xrootd
- python311Packages.fsspec-xrootd.dist
- python311Packages.gfal2-python
- python311Packages.gfal2-python.dist
- python311Packages.hepmc3
- python311Packages.rivet
- python311Packages.snakemake-storage-plugin-xrootd
- python311Packages.snakemake-storage-plugin-xrootd.dist
- python311Packages.xrootd
- python311Packages.xrootd.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.hepmc3
- rivet (python312Packages.rivet)
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- root
- root.debug
- sherpa
- thepeg
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- herwig
- ns-3
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist

  :white_check_mark: 37 packages built:

- gfal2
- gfal2-util (python311Packages.gfal2-util)
- gfal2-util.dist (python311Packages.gfal2-util.dist)
- hepmc3
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.fsspec-xrootd
- python311Packages.fsspec-xrootd.dist
- python311Packages.gfal2-python
- python311Packages.gfal2-python.dist
- python311Packages.hepmc3
- python311Packages.rivet
- python311Packages.snakemake-storage-plugin-xrootd
- python311Packages.snakemake-storage-plugin-xrootd.dist
- python311Packages.xrootd
- python311Packages.xrootd.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.hepmc3
- rivet (python312Packages.rivet)
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- root
- root.debug
- sherpa
- thepeg
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist

  :x: 3 packages failed to build:

- herwig
- sherpa
- thepeg

  :white_check_mark: 35 packages built:

- gfal2
- gfal2-util (python311Packages.gfal2-util)
- gfal2-util.dist (python311Packages.gfal2-util.dist)
- hepmc3
- ns-3
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.fsspec-xrootd
- python311Packages.fsspec-xrootd.dist
- python311Packages.gfal2-python
- python311Packages.gfal2-python.dist
- python311Packages.hepmc3
- python311Packages.rivet
- python311Packages.snakemake-storage-plugin-xrootd
- python311Packages.snakemake-storage-plugin-xrootd.dist
- python311Packages.xrootd
- python311Packages.xrootd.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.hepmc3
- rivet (python312Packages.rivet)
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- root
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---
### `aarch64-darwin`

  :fast_forward: 7 packages marked as broken and skipped:

- herwig
- ns-3
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- sherpa

  :x: 1 package failed to build:

- thepeg

  :white_check_mark: 34 packages built:

- gfal2
- gfal2-util (python311Packages.gfal2-util)
- gfal2-util.dist (python311Packages.gfal2-util.dist)
- hepmc3
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.fsspec-xrootd
- python311Packages.fsspec-xrootd.dist
- python311Packages.gfal2-python
- python311Packages.gfal2-python.dist
- python311Packages.hepmc3
- python311Packages.rivet
- python311Packages.snakemake-storage-plugin-xrootd
- python311Packages.snakemake-storage-plugin-xrootd.dist
- python311Packages.xrootd
- python311Packages.xrootd.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.hepmc3
- rivet (python312Packages.rivet)
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- root
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root
