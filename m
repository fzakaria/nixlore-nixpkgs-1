From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.horizon-eda
Date: Sat, 31 May 2025 22:25:15 +0000
Message-ID: <412776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412776
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

- `nix build nixpkgs#python3Packages.horizon-eda`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/291884944

### Relevant log output

```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Running phase: unpackPhase
unpacking source archive /nix/store/ix436hhjvvl6crp7lv05ph96fgwbbh70-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/wix/wix_version.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0 --libdir=/nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/lib --libexecdir=/nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/libexec --bindir=/nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/bin --sbindir=/nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/sbin --includedir=/nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/include --mandir=/nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/share/man --infodir=/nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/share/info --localedir=/nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
The Meson build system
Version: 1.7.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: horizon-eda
Project version: 2.6.0
C compiler for the host machine: gcc (gcc 14.2.1 "gcc (GCC) 14.2.1 20241116")
C linker for the host machine: gcc ld.bfd 2.43.1
C++ compiler for the host machine: g++ (gcc 14.2.1 "g++ (GCC) 14.2.1 20241116")
C++ linker for the host machine: g++ ld.bfd 2.43.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Library m found: YES
Library pthread found: YES
Found pkg-config: YES (/nix/store/601zbsyxn1zqx22yrif9yxa1x450qfc8-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency gtk+-3.0 found: YES 3.24.48
Run-time dependency gtkmm-3.0 found: YES 3.24.9
Run-time dependency glibmm-2.4 found: YES 2.66.7
Run-time dependency giomm-2.4 found: YES 2.66.7
Run-time dependency libpng found: YES 1.6.46
Run-time dependency epoxy found: YES 1.5.10
Run-time dependency sqlite3 found: YES 3.48.0
Run-time dependency libgit2 found: YES 1.9.0
Run-time dependency libzmq found: YES 4.3.5
Run-time dependency cppzmq found: YES 4.10.0
Run-time dependency libcurl found: YES 8.12.0
Run-time dependency librsvg-2.0 found: YES 2.59.2
Run-time dependency libarchive found: YES 3.7.7
Found CMake: /nix/store/01dapiw4pjrc9s0166dcyg9xkw0rv01z-cmake-3.31.5/bin/cmake (3.31.5)
Run-time dependency opencascade found: YES 7.6.2
Run-time dependency spnav found: NO (tried pkgconfig and cmake)
Library spnav found: NO
Run-time dependency python3 found: YES 3.13
Run-time dependency py3cairo found: YES 1.27.0
Run-time dependency osmesa found: NO (tried pkgconfig and cmake)
Run-time dependency glm found: YES 1.0.1
Has header "/usr/include/podofo-0.9/podofo/podofo.h" : NO 
Run-time dependency libpodofo09 found: NO (tried pkgconfig and cmake)
Run-time dependency libpodofo found: YES
Message: using legacy podofo
Fetching value of define "__GLIBCXX__" : 20241116 
Message: using libstdc++
Library stdc++ found: YES
Library stdc++fs found: YES
Run-time dependency uuid found: YES 2.40.4
Program python3 found: YES (/nix/store/1rp7i946hi7fa2wwx2f66w9jsqjh4n08-python3-3.13.2/bin/python3)
Build-time dependency gio-2.0 found: YES 2.82.4
Program /nix/store/18la66bfb39im9k4f97i1ksxlk8rwm09-glib-2.82.4-dev/bin/glib-compile-resources found: YES (/nix/store/18la66bfb39im9k4f97i1ksxlk8rwm09-glib-2.82.4-dev/bin/glib-compile-resources)
Build targets in project: 23
NOTICE: Future-deprecated features used:
 * 0.56.0: {'gui_app arg in executable'}

horizon-eda 2.6.0

  User defined options
    auto_features: enabled
    bindir       : /nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/bin
    buildtype    : plain
    includedir   : /nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/include
    infodir      : /nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/share/info
    libdir       : /nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/lib
    libexecdir   : /nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/libexec
    localedir    : /nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/share/locale
    mandir       : /nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/share/man
    prefix       : /nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0
    sbindir      : /nix/store/3s9fp9b2xw24flkw97y3gbl9ylq035s4-python3.13-horizon-eda-2.6.0/sbin
    wrap_mode    : nodownload

Found ninja-1.12.1 at /nix/store/24fw7j8585szpxvag9icwm692daa49s3-ninja-1.12.1/bin/ninja
Running phase: buildPhase
build flags: -j24 horizon.so
ninja: error: unknown target 'horizon.so'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250522.55d1f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source`

### Notify maintainers

@guserav @jue89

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412776
