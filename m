From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.occ-core
Date: Sun, 19 May 2024 18:11:35 +0000
Message-ID: <312955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312955
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A pythonocc-core`

### Build log
```
CMake Error at CMakeLists.txt:150 (find_package):
  Could not find a configuration file for package "OpenCASCADE" that is
  compatible with requested version "7.6.2".

  The following configuration files were considered but not accepted:

    /nix/store/sfjfl0vbv207b024638wn8xgbnwrg0nz-opencascade-occt-7.8.1/lib/cmake/opencascade/OpenCASCADEConfig.cmake, version: 7.8.1
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@gebner

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312955
