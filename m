From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-stdaux: 1.5.0 -> 1.6.0
Date: Wed, 18 Jun 2025 22:18:38 +0000
Message-ID: <417538.c2985858461@nixpkgs.nixlore.dev>
In-Reply-To: <417538@nixpkgs.nixlore.dev>
References: <417538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417538#issuecomment-2985858461
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417538`

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/15742758894

---
### `x86_64-linux` (sandbox = true)

  :x: 6 packages failed to build:

- python312Packages.pycuda
- python312Packages.pycuda.dist
- python313Packages.pycuda
- python313Packages.pycuda.dist
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 46 packages built:

- c-siphash
- c-stdaux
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
- python312Packages.siphash24
- python312Packages.siphash24.dist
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
- python313Packages.siphash24
- python313Packages.siphash24.dist

---

Error logs: `x86_64-linux`

python312Packages.pycuda
<pre>src/cpp/cuda.hpp:2234:47: warning: ‘CUresult cuProfilerInitialize(const char*, const char*, CUoutput_mode)’ is deprecated [8;;[https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]](https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations%07-Wdeprecated-declarations8;;%07])
 2234 |     CUDAPP_CALL_GUARDED(cuProfilerInitialize, (config_file, output_file, output_mode));
      |                         ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/cpp/cuda.hpp:143:27: note: in definition of macro ‘CUDAPP_CALL_GUARDED’
  143 |     cu_status_code = NAME ARGLIST; \
      |                           ^~~~~~~
In file included from src/cpp/cuda.hpp:23:
/nix/store/xbpwk3xzanxj12157byj6wjagm2wfb3c-cuda-merged-12.8/include/cudaProfiler.h:143:36: note: declared here
  143 | __CUDA_DEPRECATED CUresult CUDAAPI cuProfilerInitialize(const char *configFile, const char *outputFile, CUoutput_mode outputMode);
      |                                    ^~~~~~~~~~~~~~~~~~~~
src/wrapper/mempool.cpp: In function ‘boost::python::handle<> {anonymous}::host_pool_allocate(boost::shared_ptr<pycuda::memory_pool<host_allocator> >, boost::python::api::object, boost::python::api::object, boost::python::api::object)’:
src/wrapper/mempool.cpp:205:16: error: ‘NPY_FARRAY’ was not declared in this scope; did you mean ‘NPY_FR_Y’?
  205 |       flags |= NPY_FARRAY;
      |                ^~~~~~~~~~
      |                NPY_FR_Y
src/wrapper/mempool.cpp:207:16: error: ‘NPY_CARRAY’ was not declared in this scope; did you mean ‘NPY_WRAP’?
  207 |       flags |= NPY_CARRAY;
      |                ^~~~~~~~~~
      |                NPY_WRAP
error: command '/nix/store/pbqah1qk4b5y14fqinr1h8zvhqy71v81-gcc-wrapper-14.3.0/bin/g++' failed with exit code 1</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 6 packages failed to build:

- python312Packages.pycuda
- python312Packages.pycuda.dist
- python313Packages.pycuda
- python313Packages.pycuda.dist
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 46 packages built:

- c-siphash
- c-stdaux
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
- python312Packages.siphash24
- python312Packages.siphash24.dist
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
- python313Packages.siphash24
- python313Packages.siphash24.dist

---

Error logs: `aarch64-linux`

python312Packages.pycuda
<pre>src/cpp/cuda.hpp:2234:47: warning: ‘CUresult cuProfilerInitialize(const char*, const char*, CUoutput_mode)’ is deprecated [8;;[https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]](https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations%07-Wdeprecated-declarations8;;%07])
 2234 |     CUDAPP_CALL_GUARDED(cuProfilerInitialize, (config_file, output_file, output_mode));
      |                         ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/cpp/cuda.hpp:143:27: note: in definition of macro ‘CUDAPP_CALL_GUARDED’
  143 |     cu_status_code = NAME ARGLIST; \
      |                           ^~~~~~~
In file included from src/cpp/cuda.hpp:23:
/nix/store/962mbc9fsm4jpjjkcirqs2z6qm7m3zd5-cuda-merged-12.8/include/cudaProfiler.h:143:36: note: declared here
  143 | __CUDA_DEPRECATED CUresult CUDAAPI cuProfilerInitialize(const char *configFile, const char *outputFile, CUoutput_mode outputMode);
      |                                    ^~~~~~~~~~~~~~~~~~~~
src/wrapper/mempool.cpp: In function ‘boost::python::handle<> {anonymous}::host_pool_allocate(boost::shared_ptr<pycuda::memory_pool<host_allocator> >, boost::python::api::object, boost::python::api::object, boost::python::api::object)’:
src/wrapper/mempool.cpp:205:16: error: ‘NPY_FARRAY’ was not declared in this scope; did you mean ‘NPY_FR_Y’?
  205 |       flags |= NPY_FARRAY;
      |                ^~~~~~~~~~
      |                NPY_FR_Y
src/wrapper/mempool.cpp:207:16: error: ‘NPY_CARRAY’ was not declared in this scope; did you mean ‘NPY_WRAP’?
  207 |       flags |= NPY_CARRAY;
      |                ^~~~~~~~~~
      |                NPY_WRAP
error: command '/nix/store/290idwd3a9c2lyi5mzixyn5qrxmzihzn-gcc-wrapper-14.3.0/bin/g++' failed with exit code 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 42 packages built:

- c-siphash
- c-stdaux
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
- python312Packages.siphash24
- python312Packages.siphash24.dist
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
- python313Packages.siphash24
- python313Packages.siphash24.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.devito
- python313Packages.devito.dist

  :white_check_mark: 44 packages built:

- c-siphash
- c-stdaux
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
- python312Packages.siphash24
- python312Packages.siphash24.dist
- python313Packages.cgen
- python313Packages.cgen.dist
- python313Packages.codepy
- python313Packages.codepy.dist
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
- python313Packages.siphash24
- python313Packages.siphash24.dist

---

Error logs: `aarch64-darwin`

python313Packages.devito
<pre>28.97s call     tests/test_adjoint.py::TestAdjoint::test_adjoint_J[layers-viscoacoustic-shape17-sls-8-2-viscoacoustic_setup]
28.85s call     examples/seismic/self_adjoint/test_wavesolver_iso.py::TestWavesolver::test_adjoint_J[8-float64-shape1]
25.07s call     examples/seismic/self_adjoint/test_wavesolver_iso.py::TestWavesolver::test_linearity_adjoint_J[8-float64-shape1]
24.42s call     examples/seismic/self_adjoint/test_wavesolver_iso.py::TestWavesolver::test_linearity_adjoint_F[8-float64-shape1]
20.04s call     examples/seismic/self_adjoint/test_wavesolver_iso.py::TestWavesolver::test_adjoint_F[8-float64-shape1]
19.98s call     examples/seismic/self_adjoint/test_wavesolver_iso.py::TestWavesolver::test_linearity_forward_F[8-float64-shape1]
19.39s call     examples/seismic/viscoelastic/viscoelastic_example.py::test_viscoelastic_stability[shape1]
19.21s call     tests/test_adjoint.py::TestAdjoint::test_adjoint_J[layers-viscoacoustic-shape21-sls-8-1-viscoacoustic_setup]
18.89s call     examples/seismic/elastic/elastic_example.py::test_elastic_stability[shape1]
18.75s call     tests/test_mpi.py::TestTTI::test_opcounts_adjoint[8-225-7]
18.65s call     tests/test_adjoint.py::TestAdjoint::test_adjoint_F[layers-tti-shape23-staggered-8-1-tti_setup]
18.11s call     tests/test_mpi.py::TestTTI::test_opcounts[8-154]
18.03s call     tests/test_adjoint.py::TestAdjoint::test_adjoint_F[layers-tti-shape24-staggered-4-1-tti_setup]
17.70s call     tests/test_adjoint.py::TestAdjoint::test_adjoint_F[layers-tti-shape21-centered-8-2-tti_setup]
17.21s call     tests/test_adjoint.py::TestAdjoint::test_adjoint_J[layers-tti-shape14-centered-4-2-tti_setup]
=========================== short test summary info ============================
FAILED tests/test_tools.py::test_sorting - assert (1750278796.9670432 - 1750278796.62143) < (0.8 * (1750278796.62143 -...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 1 failures !!!!!!!!!!!!!
= 1 failed, 2463 passed, 24 skipped, 4 xfailed, 7 warnings in 1282.86s (0:21:22) =</pre>
