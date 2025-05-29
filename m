From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytools: 2025.1.2 -> 2025.1.5
Date: Thu, 29 May 2025 08:24:20 +0000
Message-ID: <405469.c2918686602@nixpkgs.nixlore.dev>
In-Reply-To: <405469@nixpkgs.nixlore.dev>
References: <405469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405469#issuecomment-2918686602
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 405469`

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/15318465543

---
### `x86_64-linux` (sandbox = true)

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

Error logs: `x86_64-linux`

xpraWithNvenc
<pre>
/nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous "fgets" (declared at line 654 of /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s, int __n,
  ^

/nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous "fread" (declared at line 728 of /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __ptr,
  ^

/nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous "fgets_unlocked" (declared at line 677 of /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s,
  ^

/nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous "fread_unlocked" (declared at line 756 of /nix/store/r25srliigrrv5q3n7y8ms6z10spvjcd9-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of "fs/share/xpra/cuda/BGRX_to_YUV444.cu".

failed to rebuild the cuda kernels ['XRGB_to_NV12', 'XRGB_to_YUV444', 'BGRX_to_NV12', 'BGRX_to_YUV444', 'BGRX_to_RGB', 'RGBX_to_RGB', 'RGBA_to_RGBAP', 'BGRA_to_RGBAP']</pre>

---
### `aarch64-linux` (sandbox = true)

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

Error logs: `aarch64-linux`

xpraWithNvenc
<pre>
/nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous "fgets" (declared at line 654 of /nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s, int __n,
  ^

/nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous "fread" (declared at line 728 of /nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __ptr,
  ^

/nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous "fgets_unlocked" (declared at line 677 of /nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s,
  ^

/nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous "fread_unlocked" (declared at line 756 of /nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of "fs/share/xpra/cuda/BGRX_to_RGB.cu".

failed to rebuild the cuda kernels ['XRGB_to_NV12', 'XRGB_to_YUV444', 'BGRX_to_NV12', 'BGRX_to_YUV444', 'BGRX_to_RGB', 'RGBX_to_RGB', 'RGBA_to_RGBAP', 'BGRA_to_RGBAP']</pre>

---
### `x86_64-darwin` (sandbox = false)

  :fast_forward: 8 packages marked as broken and skipped:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.pycuda
- python313Packages.pycuda.dist

  :white_check_mark: 36 packages built:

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
- python313Packages.devito
- python313Packages.devito.dist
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
### `aarch64-darwin` (sandbox = false)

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
