From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: 5.7.1 -> 5.8.0
Date: Fri, 11 Apr 2025 12:49:50 +0000
Message-ID: <397667.c2796826138@nixpkgs.nixlore.dev>
In-Reply-To: <397667@nixpkgs.nixlore.dev>
References: <397667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397667#issuecomment-2796826138
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 397667`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python313Packages.gfal2-python
- python313Packages.gfal2-python.dist
- python313Packages.gfal2-util
- python313Packages.gfal2-util.dist

  :white_check_mark: 36 packages built:

- gfal2
- gfal2-util
- gfal2-util.dist
- hepmc3
- herwig
- ns-3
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
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.fsspec-xrootd
- python313Packages.fsspec-xrootd.dist
- python313Packages.hepmc3
- python313Packages.rivet
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.xrootd
- python313Packages.xrootd.dist
- root
- root.debug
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

  :fast_forward: 10 packages marked as broken and skipped:

- herwig
- ns-3
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python313Packages.gfal2-python
- python313Packages.gfal2-python.dist
- python313Packages.gfal2-util
- python313Packages.gfal2-util.dist

  :white_check_mark: 34 packages built:

- gfal2
- gfal2-util
- gfal2-util.dist
- hepmc3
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
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.fsspec-xrootd
- python313Packages.fsspec-xrootd.dist
- python313Packages.hepmc3
- python313Packages.rivet
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.xrootd
- python313Packages.xrootd.dist
- root
- root.debug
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

  :fast_forward: 10 packages marked as broken and skipped:

- herwig
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python313Packages.gfal2-python
- python313Packages.gfal2-python.dist
- python313Packages.gfal2-util
- python313Packages.gfal2-util.dist
- thepeg

  :white_check_mark: 33 packages built:

- gfal2
- gfal2-util
- gfal2-util.dist
- hepmc3
- ns-3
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
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.fsspec-xrootd
- python313Packages.fsspec-xrootd.dist
- python313Packages.hepmc3
- python313Packages.rivet
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.xrootd
- python313Packages.xrootd.dist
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

  :fast_forward: 11 packages marked as broken and skipped:

- herwig
- ns-3
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python313Packages.gfal2-python
- python313Packages.gfal2-python.dist
- python313Packages.gfal2-util
- python313Packages.gfal2-util.dist
- thepeg

  :white_check_mark: 32 packages built:

- gfal2
- gfal2-util
- gfal2-util.dist
- hepmc3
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
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.fsspec-xrootd
- python313Packages.fsspec-xrootd.dist
- python313Packages.hepmc3
- python313Packages.rivet
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.xrootd
- python313Packages.xrootd.dist
- root
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root
