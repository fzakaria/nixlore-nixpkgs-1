From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmp-library: init at 3.0.0
Date: Wed, 10 Dec 2025 12:43:23 +0000
Message-ID: <405747.c3636925241@nixpkgs.nixlore.dev>
In-Reply-To: <405747@nixpkgs.nixlore.dev>
References: <405747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405747#issuecomment-3636925241
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405747`
Commit: `d194b7334f28373cb1df070a8b7b10e84ac98c8b`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- pmp-library
- pmp-library.dev

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- pmp-library
- pmp-library.dev

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-darwin`

pmp-library
<pre>[ 32%] Building CXX object src/pmp/CMakeFiles/pmp.dir/algorithms/smoothing.cpp.o
[ 33%] Building CXX object src/pmp/CMakeFiles/pmp.dir/algorithms/subdivision.cpp.o
[ 35%] Building CXX object src/pmp/CMakeFiles/pmp.dir/algorithms/triangulation.cpp.o
1 error generated.
[ 37%] Building CXX object src/pmp/CMakeFiles/pmp.dir/algorithms/utilities.cpp.o
make[2]: *** [tests/CMakeFiles/googletest.dir/build.make:79: tests/CMakeFiles/googletest.dir/__/external/googletest-1.13.0/googletest/src/gtest-all.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:230: tests/CMakeFiles/googletest.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 39%] Building CXX object src/pmp/CMakeFiles/pmp.dir/io/io.cpp.o
[ 41%] Building CXX object src/pmp/CMakeFiles/pmp.dir/io/read_obj.cpp.o
[ 42%] Building CXX object src/pmp/CMakeFiles/pmp.dir/io/read_off.cpp.o
[ 44%] Building CXX object src/pmp/CMakeFiles/pmp.dir/io/read_pmp.cpp.o
[ 46%] Building CXX object src/pmp/CMakeFiles/pmp.dir/io/read_stl.cpp.o
[ 48%] Building CXX object src/pmp/CMakeFiles/pmp.dir/io/write_obj.cpp.o
[ 50%] Building CXX object src/pmp/CMakeFiles/pmp.dir/io/write_off.cpp.o
[ 51%] Building CXX object src/pmp/CMakeFiles/pmp.dir/io/write_pmp.cpp.o
[ 53%] Building CXX object src/pmp/CMakeFiles/pmp.dir/io/write_stl.cpp.o
[ 55%] Linking CXX shared library ../../libpmp.dylib
[ 55%] Built target pmp
make: *** [Makefile:146: all] Error 2</pre>
