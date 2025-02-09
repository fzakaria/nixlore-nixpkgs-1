From: "Jerdle-code" <Jerdle-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: maxima
Date: Sun, 09 Feb 2025 21:03:46 +0000
Message-ID: <380724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380724
X-GitHub-Login: Jerdle-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Add `maxima` to your packages array and build.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/brfhw4f9h1r37rw73adr66vk7dbrarim-maxima-5.47.0.drv' failed with exit code 1;
       last 25 log lines:
       >  /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/share/pixmaps'
       >  /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/share/metainfo'
       >  /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/share/applications'
       >  /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/share/mime/packages'
       >  /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 maxima rmaxima xmaxima '/nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/share/bash-completion/completions'
       >  /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 text-x-maximasession.svg text-x-maxima-out.svg '/nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/share/pixmaps'
       >  /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 net.sourceforge.maxima.xmaxima.appdata.xml '/nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/share/metainfo'
       >  /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 net.sourceforge.maxima.xmaxima.desktop '/nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/share/applications'
       >  /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 644 x-mac.xml x-maxima-out.xml '/nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/share/mime/packages'
       > make[2]: Leaving directory '/build/maxima-5.47.0/desktopintegration'
       > make[1]: Leaving directory '/build/maxima-5.47.0/desktopintegration'
       > make[1]: Entering directory '/build/maxima-5.47.0'
       > make[2]: Entering directory '/build/maxima-5.47.0'
       > make[2]: Nothing to be done for 'install-exec-am'.
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash /build/maxima-5.47.0/install-sh -d
       > make[2]: Leaving directory '/build/maxima-5.47.0'
       > make[1]: Leaving directory '/build/maxima-5.47.0'
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0
       > checking for references to /build/ in /nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0...
       > gzipping man pages under /nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/share/man/
       > patching script interpreter paths in /nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0
       > stripping (with command strip and flags -S -p) in  /nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/lib /nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/libexec /nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/bin
       > ERROR: noBrokenSymlinks: the symlink /nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/share/emacs/site-lisp/emacs points to a missing target /nix/store/qzbi590cckik6smz14hwjlax0ikpdq6b-maxima-5.47.0/share/emacs/maxima/5.47.0/emacs
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos, unstable"`
 - nixpkgs: `/nix/store/k8nkf470zpidpa5nh76lh2x6rxfzpwa4-source`


### Notify maintainers

@doronbehar 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380724
