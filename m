From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] OneAPI Packages
Date: Mon, 23 Dec 2024 18:52:14 +0000
Message-ID: <367722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367722
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Tracking description

While the support for CUDA is quite good on nixpkgs and ROCm is [getting there](https://github.com/NixOS/nixpkgs/issues/197885), Intel's OneAPI is not entirely present. Like the tracking issue for ROCm, I wanted to have a list of packages contained in OneAPI's toolkits and track which are already packaged and still need to be.

#### Packages

- [x] Intel® oneAPI Level Zero ([L0](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/le/level-zero/package.nix))
- [x] Intel® Video Processing Library ([VPL](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/vp/vpl-gpu-rt/package.nix))
- [ ] Intel® CPU Runtime for OpenCL™ Applications with SYCL support - [about](https://www.intel.com/content/www/us/en/developer/articles/technical/intel-cpu-runtime-for-opencl-applications-with-sycl-support.html), [aur](https://aur.archlinux.org/packages/intel-opencl-runtime)
- [x] Intel LLVM - [git](https://github.com/intel/llvm)
  - #470035

##### [Base Toolkit](https://www.intel.com/content/www/us/en/developer/tools/oneapi/base-toolkit-download.html?packages=oneapi-toolkit&oneapi-toolkit-os=linux&oneapi-lin=offline)

- [x] Intel® oneAPI DPC++/C++ Compiler ([intel-llvm](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/in/intel-llvm/package.nix))
  - #245031
  - #470035
- [ ] Intel® DPC++ Compatibility Tool
- [ ] Intel® Distribution for GDB*
- [ ] Intel® oneAPI DPC++ Library (oneDPL)
  - #513438
- [x] Intel® oneAPI Threading Building Blocks ([oneTBB](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/on/onetbb/package.nix))
- [x] Intel® oneAPI Math Kernel Library ([oneMKL](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/mk/mkl/package.nix))
- [x] Intel® oneAPI Deep Neural Network Library ([oneDNN](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/libraries/oneDNN/default.nix))
- [ ] Intel® oneAPI Data Analytics Library (oneDAL)
- [ ] Intel® oneAPI Collective Communications Library (oneCCL)
- [ ] Intel® Integrated Performance Primitives
- [ ] Intel® Cryptography Primitives Library
- [ ] Intel® Advisor
- [ ] Intel® VTune™ Profiler
  - #353528
  - #307132

##### [HPC Toolkit](https://www.intel.com/content/www/us/en/developer/tools/oneapi/hpc-toolkit-download.html?packages=hpc-toolkit&hpc-toolkit-os=linux&hpc-toolkit-lin=offline)

- [x] Base Toolkit
  - #448561
- [ ] Intel® Fortran Compiler
- [ ] Intel® MPI Library

#### Config

- [ ] Like cudaSupport and rocmSupport, oneapiSupport could be provided to packages, which can have oneapi as an additional dependency, like pytorch, jaxlib, ...
- [ ] OneAPI team?

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367722
