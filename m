From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: msmtp
Date: Tue, 15 Jul 2025 16:25:18 +0000
Message-ID: <425490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425490
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build system with msmtp

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/302608279

### Relevant log output

```console
error: builder for '/nix/store/7mn2fbdww34kbkfi9pn43i9if0d0f8wz-msmtp-binaries-1.8.26.drv' failed with exit code 1;
       last 16 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/l125sqrkvd74hkzdpjjv8m2jp6mqllrk-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: autoreconfPhase
       > autoreconf: Entering directory `.'
       > autoreconf: configure.ac: not using Gettext
       > autoreconf: running: aclocal --force
       > configure.ac:46: warning: macro 'AM_GNU_GETTEXT' not found in library
       > autoreconf: configure.ac: tracing
       > autoreconf: configure.ac: not using Libtool
       > autoreconf: running: /nix/store/1ans1hyrvyqpkbddqbifdfym7v0kpyra-autoconf-2.69/bin/autoconf --force
       > configure.ac:46: error: possibly undefined macro: AM_GNU_GETTEXT
       >       If this token and others are legitimate, please use m4_pattern_allow.
       >       See the Autoconf documentation.
       > autoreconf: /nix/store/1ans1hyrvyqpkbddqbifdfym7v0kpyra-autoconf-2.69/bin/autoconf failed with exit status: 1
       For full logs, run:
         nix log /nix/store/7mn2fbdww34kbkfi9pn43i9if0d0f8wz-msmtp-binaries-1.8.26.drv
copying path '/nix/store/pvd2sqlm0l1rgf4l14cwblp7ax4612gi-python3.13-pycparser-2.22' from 'https://cache.nixos.org'
copying path '/nix/store/5rsrzx4j4pzkzm1a3dyvxk0arg70cly3-python3.13-pycairo-1.27.0' from 'https://cache.nixos.org'
copying path '/nix/store/s8l9qy4h8bcxlgkca6660bax048yh16q-python3.13-pydantic-core-2.33.2' from 'https://cache.nixos.org'
copying path '/nix/store/cahcj4b1za7m2xxm3181b21772f1kfgz-python3.13-pycryptodomex-3.23.0' from 'https://cache.nixos.org'
copying path '/nix/store/ka3hvg5yi4a4326g6ji3dk3bzgpxcrhh-python3.13-pyelftools-0.32' from 'https://cache.nixos.org'
copying path '/nix/store/9ralz19nb2vxii8flnpz0j2nqaddlk77-python3.13-pycodestyle-2.14.0' from 'https://cache.nixos.org'
error: 1 dependencies of derivation '/nix/store/9qinc3xwqqnzbnjwjv13nvn0gk9rvyn3-msmtp-1.8.26.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dfp3xcynckaz0nyrzsnlv3wrgh17naai-hm_gitconfig.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c444y9vd8j70dl6b4gbvkbzjiaqc5mxv-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fra79fj8yc2636zz95qqxl3gn7297wc8-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2lapbl3233pmqg5rid2drzyfg5ch6a5q-msmtp-1.8.26-fish-completions.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@peterhoeg 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425490
