From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.7.33 -> 0.7.34
Date: Sat, 02 Aug 2025 14:13:05 +0000
Message-ID: <423370.r3081055261@nixpkgs.nixlore.dev>
In-Reply-To: <423370@nixpkgs.nixlore.dev>
References: <423370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423370#pullrequestreview-3081055261
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The upstream changes appear quite harmless to me. Only 4 commits, adding 1 new feature.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423370`
Commit: `01294e0ff50a17adf2d95a41f1be38242aa89bc5`

---
### `x86_64-linux`

  :white_check_mark: 41 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- dnf5
- dnf5.man
- libdnf
- libdnf.dev
- libdnf.py (python313Packages.libdnf, python313Packages.libdnf.dev, python313Packages.libdnf.py)
- libmamba
- libsolv
- mamba-cpp
- microdnf
- micromamba
- python312Packages.conda
- python312Packages.conda-libmamba-solver
- python312Packages.conda-libmamba-solver.dist
- python312Packages.conda.dist
- python312Packages.dnf-plugins-core
- python312Packages.dnf-plugins-core.man
- python312Packages.dnf4
- python312Packages.dnf4.man
- python312Packages.dnf4.py
- python312Packages.libdnf (python312Packages.libdnf.dev, python312Packages.libdnf.py)
- python312Packages.libmambapy
- python312Packages.libmambapy.dist
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.conda.dist
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man
- tdnf

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
