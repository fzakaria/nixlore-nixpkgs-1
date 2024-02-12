From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: ZLUDA
Date: Mon, 12 Feb 2024 21:23:19 +0000
Message-ID: <288392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288392
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

 [ZLUDA](https://github.com/vosen/ZLUDA) lets you run unmodified CUDA applications with AMD GPUs. 

There was a recent good writeup of the capabilities at [phoronix](https://www.phoronix.com/review/radeon-cuda-zluda) so I tried compiling it and running some cuda samples. Seemed to work fine.

Dependencies for building:
```
    rocmPackages.clr
    rocmPackages.miopen
    rocmPackages.rocm-smi
    rocmPackages.rocsparse
    rocmPackages.rocsolver
    rocmPackages.rocblas
    rocmPackages.hipblas
    rocmPackages.rocm-cmake
    rocmPackages.hipfft
    python3
    cargo
    rustc
    cmake
    clang
    zlib
    libxml2
    libedit
```

Additional build notes:
- as [hipBLASLt](https://github.com/ROCm/hipBLASLt) is not available on nixpkgs I did comment out `zluda_blaslt` from Cargo.toml to be able to successfully build.

If no-one is interested I might end up packaging it myself at later date, but as I'm not that active on the ML space it might benefit from more active maintainer :shrug: 

**Metadata**

* homepage URL: https://github.com/vosen/ZLUDA
* source URL: https://github.com/vosen/ZLUDA
* license: mit, apache2
* platforms: linux
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288392
