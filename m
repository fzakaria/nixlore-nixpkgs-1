From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-25.05] python312Packages.torch: 2.6.0 -> 2.7.0
Date: Tue, 24 Jun 2025 08:50:14 +0000
Message-ID: <417514.c2999407273@nixpkgs.nixlore.dev>
In-Reply-To: <417514@nixpkgs.nixlore.dev>
References: <417514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417514#issuecomment-2999407273
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417514 --package python3Packages.torch.tests --package python312Packages.torch`
Commit: `55c348bc278f178b0e63201244db15496fc66cd0`

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.torch
- python312Packages.torch.cxxdev (python312Packages.torch.cxxdev.cxxdev, python312Packages.torch.cxxdev.dev, python312Packages.torch.cxxdev.dist, python312Packages.torch.cxxdev.lib)
- python312Packages.torch.dev (python312Packages.torch.dev.cxxdev, python312Packages.torch.dev.dev, python312Packages.torch.dev.dist, python312Packages.torch.dev.lib)
- python312Packages.torch.dist (python312Packages.torch.dist.cxxdev, python312Packages.torch.dist.dev, python312Packages.torch.dist.dist, python312Packages.torch.dist.lib)
- python312Packages.torch.lib (python312Packages.torch.lib.cxxdev, python312Packages.torch.lib.dev, python312Packages.torch.lib.dist, python312Packages.torch.lib.lib)
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.tester-compileCuda
- python3Packages.torch.tests.tester-compileRocm
- python3Packages.torch.tests.tester-cudaAvailable
- python3Packages.torch.tests.tester-rocmAvailable

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- python312Packages.torch
- python312Packages.torch.cxxdev (python312Packages.torch.cxxdev.cxxdev, python312Packages.torch.cxxdev.dev, python312Packages.torch.cxxdev.dist, python312Packages.torch.cxxdev.lib)
- python312Packages.torch.dev (python312Packages.torch.dev.cxxdev, python312Packages.torch.dev.dev, python312Packages.torch.dev.dist, python312Packages.torch.dev.lib)
- python312Packages.torch.dist (python312Packages.torch.dist.cxxdev, python312Packages.torch.dist.dev, python312Packages.torch.dist.dist, python312Packages.torch.dist.lib)
- python312Packages.torch.lib (python312Packages.torch.lib.cxxdev, python312Packages.torch.lib.dev, python312Packages.torch.lib.dist, python312Packages.torch.lib.lib)
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.tester-compileCuda
- python3Packages.torch.tests.tester-cudaAvailable

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- python3Packages.torch.tests.compileCpu

  :white_check_mark: 7 packages built:

- python312Packages.torch
- python312Packages.torch.cxxdev (python312Packages.torch.cxxdev.cxxdev, python312Packages.torch.cxxdev.dev, python312Packages.torch.cxxdev.dist, python312Packages.torch.cxxdev.lib)
- python312Packages.torch.dev (python312Packages.torch.dev.cxxdev, python312Packages.torch.dev.dev, python312Packages.torch.dev.dist, python312Packages.torch.dev.lib)
- python312Packages.torch.dist (python312Packages.torch.dist.cxxdev, python312Packages.torch.dist.dev, python312Packages.torch.dist.dist, python312Packages.torch.dist.lib)
- python312Packages.torch.lib (python312Packages.torch.lib.cxxdev, python312Packages.torch.lib.dev, python312Packages.torch.lib.dist, python312Packages.torch.lib.lib)
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-compileCpu

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- python3Packages.torch.tests.compileCpu

  :white_check_mark: 7 packages built:

- python312Packages.torch
- python312Packages.torch.cxxdev (python312Packages.torch.cxxdev.cxxdev, python312Packages.torch.cxxdev.dev, python312Packages.torch.cxxdev.dist, python312Packages.torch.cxxdev.lib)
- python312Packages.torch.dev (python312Packages.torch.dev.cxxdev, python312Packages.torch.dev.dev, python312Packages.torch.dev.dist, python312Packages.torch.dev.lib)
- python312Packages.torch.dist (python312Packages.torch.dist.cxxdev, python312Packages.torch.dist.dev, python312Packages.torch.dist.dist, python312Packages.torch.dist.lib)
- python312Packages.torch.lib (python312Packages.torch.lib.cxxdev, python312Packages.torch.lib.dev, python312Packages.torch.lib.dist, python312Packages.torch.lib.lib)
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-compileCpu

---

Error logs: `x86_64-darwin`

python3Packages.torch.tests.compileCpu
<pre>
Command:
clang++ /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld12/lw/clwutgoanvmqfi6u6ichfmfo7d2ikrc2ud4zwxgtg3d6etu7llc2.cpp -D TORCH_INDUCTOR_CPP_WRAPPER -D STANDALONE_TORCH_HEADER -D C10_USING_CUSTOM_GENERATED_MACROS -shared -fPIC -undefined dynamic_lookup -O3 -DNDEBUG -fno-trapping-math -funsafe-math-optimizations -ffinite-math-only -fno-signed-zeros -fno-math-errno -fexcess-precision=fast -fno-finite-math-only -fno-unsafe-math-optimizations -ffp-contract=off -Wall -std=c++17 -Wno-unused-variable -Wno-unknown-pragmas -Xclang -fopenmp -I/nix/store/g13l84j8gn1fdhl3pzkg2r9ip9jz1hhd-python3-3.12.10/include/python3.12 -I/nix/store/6vi666dc2cg97nf4sxma7zcaq19gr36i-python3-3.12.10-env/lib/python3.12/site-packages/torch/include -I/nix/store/6vi666dc2cg97nf4sxma7zcaq19gr36i-python3-3.12.10-env/lib/python3.12/site-packages/torch/include/torch/csrc/api/include -D_GLIBCXX_USE_CXX11_ABI=0 -L/nix/store/g13l84j8gn1fdhl3pzkg2r9ip9jz1hhd-python3-3.12.10/lib -L/nix/store/6vi666dc2cg97nf4sxma7zcaq19gr36i-python3-3.12.10-env/lib/python3.12/site-packages/torch/lib -o /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld12/lw/clwutgoanvmqfi6u6ichfmfo7d2ikrc2ud4zwxgtg3d6etu7llc2.so

Output:
In file included from /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld12/lw/clwutgoanvmqfi6u6ichfmfo7d2ikrc2ud4zwxgtg3d6etu7llc2.cpp:2:
/private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld12/pi/cpicxudqmdsjh5cm4klbtbrvy2cxwr7whxl3md2zzdjdf3orvfdf.h:11:10: fatal error: 'omp.h' file not found
   11 | #include <omp.h>
      |          ^~~~~~~
1 error generated.

OpenMP support not found. Please try one of the following solutions:
(1) Set the `CXX` environment variable to a compiler other than Apple clang++/g++ that has builtin OpenMP support;
(2) install OpenMP via conda: `conda install llvm-openmp`;
(3) install libomp via brew: `brew install libomp`;
(4) manually setup OpenMP and set the `OMP_PREFIX` environment variable to point to a path with `include/omp.h` under it.

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
</pre>

---

Error logs: `aarch64-darwin`

python3Packages.torch.tests.compileCpu
<pre>
Command:
clang++ /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld12/ir/cirqi6crtqgtu53qxszunikwsjqti3eewgzqqvfebwxfmllc2abg.cpp -D TORCH_INDUCTOR_CPP_WRAPPER -D STANDALONE_TORCH_HEADER -D C10_USING_CUSTOM_GENERATED_MACROS -D CPU_CAPABILITY_NEON -D AT_BUILD_ARM_VEC256_WITH_SLEEF -shared -fPIC -undefined dynamic_lookup -O3 -DNDEBUG -fno-trapping-math -funsafe-math-optimizations -ffinite-math-only -fno-signed-zeros -fno-math-errno -fexcess-precision=fast -fno-finite-math-only -fno-unsafe-math-optimizations -ffp-contract=off -Wall -std=c++17 -Wno-unused-variable -Wno-unknown-pragmas -Xclang -fopenmp -I/nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/include/python3.12 -I/nix/store/fakvj43h0a9993cf73rgfkk4nljb5h8z-python3-3.12.10-env/lib/python3.12/site-packages/torch/include -I/nix/store/fakvj43h0a9993cf73rgfkk4nljb5h8z-python3-3.12.10-env/lib/python3.12/site-packages/torch/include/torch/csrc/api/include -D_GLIBCXX_USE_CXX11_ABI=0 -L/nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/lib -L/nix/store/fakvj43h0a9993cf73rgfkk4nljb5h8z-python3-3.12.10-env/lib/python3.12/site-packages/torch/lib -o /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld12/ir/cirqi6crtqgtu53qxszunikwsjqti3eewgzqqvfebwxfmllc2abg.so

Output:
In file included from /private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld12/ir/cirqi6crtqgtu53qxszunikwsjqti3eewgzqqvfebwxfmllc2abg.cpp:2:
/private/tmp/nix-build-test-torch-compile-cpu.drv-0/torchinductor__nixbld12/pi/cpicxudqmdsjh5cm4klbtbrvy2cxwr7whxl3md2zzdjdf3orvfdf.h:11:10: fatal error: 'omp.h' file not found
   11 | #include <omp.h>
      |          ^~~~~~~
1 error generated.

OpenMP support not found. Please try one of the following solutions:
(1) Set the `CXX` environment variable to a compiler other than Apple clang++/g++ that has builtin OpenMP support;
(2) install OpenMP via conda: `conda install llvm-openmp`;
(3) install libomp via brew: `brew install libomp`;
(4) manually setup OpenMP and set the `OMP_PREFIX` environment variable to point to a path with `include/omp.h` under it.

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
</pre>
