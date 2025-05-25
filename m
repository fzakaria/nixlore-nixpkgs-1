From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytools: 2025.1.2 -> 2025.1.5
Date: Sun, 25 May 2025 00:01:50 +0000
Message-ID: <405469.c2907502795@nixpkgs.nixlore.dev>
In-Reply-To: <405469@nixpkgs.nixlore.dev>
References: <405469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405469#issuecomment-2907502795
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405469`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python312Packages.pyopencl
- python312Packages.pyopencl.dist
- python312Packages.reikna
- python312Packages.reikna.dist
- python313Packages.pyopencl
- python313Packages.pyopencl.dist
- python313Packages.reikna
- python313Packages.reikna.dist
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 36 packages built:

- python312Packages.cgen
- python312Packages.cgen.dist
- python312Packages.codepy
- python312Packages.codepy.dist
- python312Packages.devito
- python312Packages.devito.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.genpy
- python312Packages.genpy.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.pymbolic
- python312Packages.pymbolic.dist
- python312Packages.pytools
- python312Packages.pytools.dist
- python313Packages.cgen
- python313Packages.cgen.dist
- python313Packages.codepy
- python313Packages.codepy.dist
- python313Packages.devito
- python313Packages.devito.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.genpy
- python313Packages.genpy.dist
- python313Packages.loopy
- python313Packages.loopy.dist
- python313Packages.pycuda
- python313Packages.pycuda.dist
- python313Packages.pymbolic
- python313Packages.pymbolic.dist
- python313Packages.pytools
- python313Packages.pytools.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 44 packages built:

- python312Packages.cgen
- python312Packages.cgen.dist
- python312Packages.codepy
- python312Packages.codepy.dist
- python312Packages.devito
- python312Packages.devito.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.genpy
- python312Packages.genpy.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.pymbolic
- python312Packages.pymbolic.dist
- python312Packages.pyopencl
- python312Packages.pyopencl.dist
- python312Packages.pytools
- python312Packages.pytools.dist
- python312Packages.reikna
- python312Packages.reikna.dist
- python313Packages.cgen
- python313Packages.cgen.dist
- python313Packages.codepy
- python313Packages.codepy.dist
- python313Packages.devito
- python313Packages.devito.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.genpy
- python313Packages.genpy.dist
- python313Packages.loopy
- python313Packages.loopy.dist
- python313Packages.pycuda
- python313Packages.pycuda.dist
- python313Packages.pymbolic
- python313Packages.pymbolic.dist
- python313Packages.pyopencl
- python313Packages.pyopencl.dist
- python313Packages.pytools
- python313Packages.pytools.dist
- python313Packages.reikna
- python313Packages.reikna.dist

---
### `x86_64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.pycuda
- python313Packages.pycuda.dist

  :x: 2 packages failed to build:

- python313Packages.devito
- python313Packages.devito.dist

  :white_check_mark: 34 packages built:

- python312Packages.cgen
- python312Packages.cgen.dist
- python312Packages.codepy
- python312Packages.codepy.dist
- python312Packages.devito
- python312Packages.devito.dist
- python312Packages.genpy
- python312Packages.genpy.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python312Packages.pymbolic
- python312Packages.pymbolic.dist
- python312Packages.pyopencl
- python312Packages.pyopencl.dist
- python312Packages.pytools
- python312Packages.pytools.dist
- python312Packages.reikna
- python312Packages.reikna.dist
- python313Packages.cgen
- python313Packages.cgen.dist
- python313Packages.codepy
- python313Packages.codepy.dist
- python313Packages.genpy
- python313Packages.genpy.dist
- python313Packages.loopy
- python313Packages.loopy.dist
- python313Packages.pymbolic
- python313Packages.pymbolic.dist
- python313Packages.pyopencl
- python313Packages.pyopencl.dist
- python313Packages.pytools
- python313Packages.pytools.dist
- python313Packages.reikna
- python313Packages.reikna.dist

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.pycuda
- python312Packages.pycuda.dist
- python313Packages.pycuda
- python313Packages.pycuda.dist

  :white_check_mark: 40 packages built:

- python312Packages.cgen
- python312Packages.cgen.dist
- python312Packages.codepy
- python312Packages.codepy.dist
- python312Packages.devito
- python312Packages.devito.dist
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.genpy
- python312Packages.genpy.dist
- python312Packages.loopy
- python312Packages.loopy.dist
- python312Packages.pymbolic
- python312Packages.pymbolic.dist
- python312Packages.pyopencl
- python312Packages.pyopencl.dist
- python312Packages.pytools
- python312Packages.pytools.dist
- python312Packages.reikna
- python312Packages.reikna.dist
- python313Packages.cgen
- python313Packages.cgen.dist
- python313Packages.codepy
- python313Packages.codepy.dist
- python313Packages.devito
- python313Packages.devito.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.genpy
- python313Packages.genpy.dist
- python313Packages.loopy
- python313Packages.loopy.dist
- python313Packages.pymbolic
- python313Packages.pymbolic.dist
- python313Packages.pyopencl
- python313Packages.pyopencl.dist
- python313Packages.pytools
- python313Packages.pytools.dist
- python313Packages.reikna
- python313Packages.reikna.dist
