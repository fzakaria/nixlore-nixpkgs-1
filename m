From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Build_failure:_bambu-studio_=EF=BC=88with_cudaSupport)?=
Date: Thu, 29 May 2025 05:36:18 +0000
Message-ID: <411969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411969
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```nix
nixpkgs.config.cudaSupport = true;
```


### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
bambu-studio> CMake Error at /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FindCUDA.cmake:883 (message):
bambu-studio>   Specify CUDA_TOOLKIT_ROOT_DIR
bambu-studio> Call Stack (most recent call first):
bambu-studio>   /nix/store/3lj58lqpqsnzcl2jl4vbx8jjg8y219f4-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
bambu-studio>   /nix/store/3lj58lqpqsnzcl2jl4vbx8jjg8y219f4-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
bambu-studio>   src/libslic3r/CMakeLists.txt:454 (find_package)
bambu-studio>
bambu-studio>
bambu-studio> -- Configuring incomplete, errors occurred!
error: builder for '/nix/store/ky2d5hxd06ajz88wzzdvm7caf6q33mwi-bambu-studio-01.10.02.76.drv' failed with exit code 1;
```

### Additional context

_No response_

### System metadata

$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250523.063f43f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/7z0c39jdpwfp86vbibi8q2l0pa22y77s-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/411969
