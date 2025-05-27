From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mlt-7.32.0
Date: Tue, 27 May 2025 05:55:54 +0000
Message-ID: <411302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411302
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

After added NVIDIA/CUDA

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
--   No package 'lilv-0' found
CMake Error at /nix/store/3lj58lqpqsnzcl2jl4vbx8jjg8y219f4-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package):
  By not providing "FindCUDA.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "CUDA", but
  CMake did not find one.

  Could not find a package configuration file provided by "CUDA" with any of
  the following names:

    CUDAConfig.cmake
    cuda-config.cmake

  Add the installation prefix of "CUDA" to CMAKE_PREFIX_PATH or set
  "CUDA_DIR" to a directory containing one of the above files.  If "CUDA"
  provides a separate development package or SDK, be sure it has been
  installed.
Call Stack (most recent call first):
  /nix/store/3lj58lqpqsnzcl2jl4vbx8jjg8y219f4-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  CMakeLists.txt:284 (find_package)


-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/2fi2d5nbg0x0wqjc4q4hknsp0i9hq8qw-mlt-7.32.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/6mqzyf7mf4bxigg4rx8hr0d3jla5f588-kdenlive-25.04.1.drv' failed to build
building '/nix/store/56qvnnz3lr3lwpl8rvyg5lrqfh8drpm7-X-Restart-Triggers-systemd-tmpfiles-resetup.drv'...
error: 1 dependencies of derivation '/nix/store/k1fby5aaf6pdjfsrd879z3swm5mryd7n-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a8lhbjzb9azz57hk56cqxk018rcpmjqn-nixos-system-kirill-25.11pre805967.62b852f6c674.drv' failed to build
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.11 (Xantusia), 25.11pre804993.063f43f2dbde`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/q77bimb1bsj1xb1289asi8n358347pdx-nixos/nixos`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411302
