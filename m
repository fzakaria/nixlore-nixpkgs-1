From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtensor-blas: init at 0.21.0
Date: Mon, 23 Jun 2025 17:20:13 +0000
Message-ID: <417857.c2997265627@nixpkgs.nixlore.dev>
In-Reply-To: <417857@nixpkgs.nixlore.dev>
References: <417857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417857#issuecomment-2997265627
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417857`
Commit: `814f7750140a9b7432018175f6f8df2708bc2d4c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xtensor-blas

---
### `aarch64-linux`

  :x: 1 package failed to build:

- xtensor-blas

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- xtensor-blas

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- xtensor-blas

---

Error logs: `x86_64-linux`

xtensor-blas
<pre>      |          ^~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:205: test/CMakeFiles/test_xtensor_blas.dir/test_float_norm.cpp.o] Error 1
/build/source/test/test_lstsq.cpp:15:10: fatal error: xtensor/xarray.hpp: No such file or directory
   15 | #include "xtensor/xarray.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~
compilation terminated.
/build/source/test/test_dot_extended.cpp:15:10: fatal error: xtensor/xarray.hpp: No such file or directory
   15 | #include "xtensor/xarray.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~
compilation terminated.
/build/source/test/test_qr.cpp:15:10: fatal error: xtensor/xarray.hpp: No such file or directory
   15 | #include "xtensor/xarray.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:135: test/CMakeFiles/test_xtensor_blas.dir/test_lstsq.cpp.o] Error 1
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:191: test/CMakeFiles/test_xtensor_blas.dir/test_dot_extended.cpp.o] Error 1
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:149: test/CMakeFiles/test_xtensor_blas.dir/test_qr.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:107: test/CMakeFiles/test_xtensor_blas.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---

Error logs: `aarch64-linux`

xtensor-blas
<pre>make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:163: test/CMakeFiles/test_xtensor_blas.dir/test_dot.cpp.o] Error 1
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:177: test/CMakeFiles/test_xtensor_blas.dir/test_tensordot.cpp.o] Error 1
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:205: test/CMakeFiles/test_xtensor_blas.dir/test_float_norm.cpp.o] Error 1
/build/source/test/test_dot_extended.cpp:15:10: fatal error: xtensor/xarray.hpp: No such file or directory
   15 | #include "xtensor/xarray.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~
/build/source/test/test_qr.cpp:15:10: fatal error: xtensor/xarray.hpp: No such file or directory
   15 | #include "xtensor/xarray.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~
compilation terminated.
compilation terminated.
/build/source/test/test_lstsq.cpp:15:10: fatal error: xtensor/xarray.hpp: No such file or directory
   15 | #include "xtensor/xarray.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:149: test/CMakeFiles/test_xtensor_blas.dir/test_qr.cpp.o] Error 1
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:191: test/CMakeFiles/test_xtensor_blas.dir/test_dot_extended.cpp.o] Error 1
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:135: test/CMakeFiles/test_xtensor_blas.dir/test_lstsq.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:107: test/CMakeFiles/test_xtensor_blas.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---

Error logs: `x86_64-darwin`

xtensor-blas
<pre>      |          ^~~~~~~~~~~~~~~~~~~~x
array.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-xtensor-blas-0.21.0.drv-1/source/test/test_blas.cpp:10:10: fatal error: 'xtensor/xarray.hpp' file not found
   10 | #include "xtensor/xarray.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-xtensor-blas-0.21.0.drv-1/source/test/test_lstsq.cpp:15:10: fatal error: 'xtensor/xarray.hpp' file not found
   15 | #include "xtensor/xarray.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~
1 error generated.
1 error generated.
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:93: test/CMakeFiles/test_xtensor_blas.dir/test_blas.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
1 error generated.
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:121: test/CMakeFiles/test_xtensor_blas.dir/test_linalg.cpp.o] Error 1
1 error generated.
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:135: test/CMakeFiles/test_xtensor_blas.dir/test_lstsq.cpp.o] Error 1
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:107: test/CMakeFiles/test_xtensor_blas.dir/test_lapack.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:107: test/CMakeFiles/test_xtensor_blas.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

xtensor-blas
<pre>   15 | #include "xtensor/xarray.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~
1 error generated.
1 error generated.
[ 54%] Building CXX object test/CMakeFiles/test_xtensor_blas.dir/test_qr.cpp.o
1 error generated.
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:135: test/CMakeFiles/test_xtensor_blas.dir/test_lstsq.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:107: test/CMakeFiles/test_xtensor_blas.dir/test_lapack.cpp.o] Error 1
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:93: test/CMakeFiles/test_xtensor_blas.dir/test_blas.cpp.o] Error 1
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
1 error generated.
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:121: test/CMakeFiles/test_xtensor_blas.dir/test_linalg.cpp.o] Error 1
/tmp/nix-build-xtensor-blas-0.21.0.drv-0/source/test/test_qr.cpp:15:10: fatal error: 'xtensor/xarray.hpp' file not found
   15 | #include "xtensor/xarray.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [test/CMakeFiles/test_xtensor_blas.dir/build.make:149: test/CMakeFiles/test_xtensor_blas.dir/test_qr.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:107: test/CMakeFiles/test_xtensor_blas.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
