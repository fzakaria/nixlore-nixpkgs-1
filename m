From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libsForQt5.mauiPackages: 3.0.2 -> 3.1.0
Date: Wed, 28 Feb 2024 03:17:18 +0000
Message-ID: <291987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291987
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pix fails to build with
```
In file included from /build/pix-3.1.0/src/models/cities/citiesmodel.cpp:3:
/nix/store/yhi8jd368sv19vazm6bg6zhlb4y0izlb-mauikit-imagetools-3.1.0/include/MauiKit3/ImageTools/cities.h:11:10: fatal error: kdtree.hpp: No such file or directory
   11 | #include "kdtree.hpp"
      |          ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/pix.dir/build.make:316: src/CMakeFiles/pix.dir/models/cities/citiesmodel.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/pix-3.1.0/src/models/folders/placesmodel.cpp:10:
/nix/store/yhi8jd368sv19vazm6bg6zhlb4y0izlb-mauikit-imagetools-3.1.0/include/MauiKit3/ImageTools/cities.h:11:10: fatal error: kdtree.hpp: No such file or directory
   11 | #include "kdtree.hpp"
      |          ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/pix.dir/build.make:288: src/CMakeFiles/pix.dir/models/folders/placesmodel.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:265: src/CMakeFiles/pix.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
## Description of changes
https://mauikit.org/blog/maui-release-briefing-5/

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @milahu

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/291987
base-commit: 442dba6ba4ab103f76a48c7cef51e512f47249f2
