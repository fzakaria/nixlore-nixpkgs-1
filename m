From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.scipp: init at 25.05.1
Date: Sun, 25 May 2025 00:38:40 +0000
Message-ID: <410117.c2907527862@nixpkgs.nixlore.dev>
In-Reply-To: <410117@nixpkgs.nixlore.dev>
References: <410117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410117#issuecomment-2907527862
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 410117`
Commit: `8060aa94351d74daede65cb3c7c0d71ccb5675b3`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.scipp
- python312Packages.scipp.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.scipp
- python313Packages.scipp.dist

  :white_check_mark: 9 packages built:

- python312Packages.mpltoolbox
- python312Packages.mpltoolbox.dist
- python312Packages.units-llnl
- python312Packages.units-llnl.dist
- python313Packages.mpltoolbox
- python313Packages.mpltoolbox.dist
- python313Packages.units-llnl
- python313Packages.units-llnl.dist
- units-llnl

---

Error logs: `aarch64-darwin`

python312Packages.scipp
<pre>  335 |     slicer<T>::template set(self, to_dim_type(std::move(index)), data);
      |                         ^
2 errors generated.

[222/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/bins.cpp.o
[223/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/groupby.cpp.o
[224/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/py_object.cpp.o
[225/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/scipp.cpp.o
[226/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/operations.cpp.o
[227/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/trigonometry.cpp.o
[228/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/unit.cpp.o
[229/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/unary.cpp.o
[230/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/transform.cpp.o
[231/326] Building CXX object lib/variable/CMakeFiles/scipp-variable.dir/arithmetic.cpp.o
[232/326] Building CXX object lib/dataset/CMakeFiles/scipp-dataset.dir/bins.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.scipp
<pre>  335 |     slicer<T>::template set(self, to_dim_type(std::move(index)), data);
      |                         ^
2 errors generated.

[222/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/groupby.cpp.o
[223/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/bins.cpp.o
[224/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/py_object.cpp.o
[225/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/scipp.cpp.o
[226/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/operations.cpp.o
[227/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/trigonometry.cpp.o
[228/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/unit.cpp.o
[229/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/unary.cpp.o
[230/326] Building CXX object lib/python/CMakeFiles/_scipp.dir/transform.cpp.o
[231/326] Building CXX object lib/variable/CMakeFiles/scipp-variable.dir/arithmetic.cpp.o
[232/326] Building CXX object lib/dataset/CMakeFiles/scipp-dataset.dir/bins.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
