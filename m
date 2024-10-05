From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Sat, 05 Oct 2024 10:32:10 +0000
Message-ID: <345954.c2395011823@nixpkgs.nixlore.dev>
In-Reply-To: <345954@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#issuecomment-2395011823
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

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :white_check_mark: 34 packages built:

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
- python311Packages.snakemake-storage-plugin-xrootd
- python311Packages.snakemake-storage-plugin-xrootd.dist
- python311Packages.xrootd
- python311Packages.xrootd.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.hepmc3
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- root
- root.debug
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---
### `aarch64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- ns-3
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :white_check_mark: 33 packages built:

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
- python311Packages.snakemake-storage-plugin-xrootd
- python311Packages.snakemake-storage-plugin-xrootd.dist
- python311Packages.xrootd
- python311Packages.xrootd.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.hepmc3
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- root
- root.debug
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

  :x: 4 packages failed to build:

- python311Packages.snakemake-storage-plugin-xrootd
- python311Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist

  :white_check_mark: 29 packages built:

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
- python311Packages.xrootd
- python311Packages.xrootd.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.hepmc3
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

  :fast_forward: 39 packages marked as broken and skipped:

- gfal2
- gfal2-util
- gfal2-util.dist
- hepmc3
- ns-3
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.fsspec-xrootd
- python311Packages.fsspec-xrootd.dist
- python311Packages.gfal2-python
- python311Packages.gfal2-python.dist
- python311Packages.gfal2-util
- python311Packages.gfal2-util.dist
- python311Packages.hepmc3
- python311Packages.snakemake-storage-plugin-xrootd
- python311Packages.snakemake-storage-plugin-xrootd.dist
- python311Packages.xrootd
- python311Packages.xrootd.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python312Packages.hepmc3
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
