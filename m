From: "unexcellent" <unexcellent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: brave
Date: Tue, 03 Dec 2024 16:11:46 +0000
Message-ID: <361480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361480
X-GitHub-Login: unexcellent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

environment.systemPackages = [ pkgs.brave ];

## Build log

Build Log
```
error: builder for '/nix/store/7fgvy28h32ggb8pnzq4hhp1msm19igkd-sbc-2.0.drv' failed with exit code 2;
       last 10 log lines:
       >   CCLD     src/sbcinfo
       >   CC       src/sbcdec.o
       > clang-16: warning: optimization flag '-fgcse-after-reload' is not supported [-Wignored-optimization-argument]
       > clang-16: warning: optimization flag '-funswitch-loops' is not supported [-Wignored-optimization-argument]
       > src/sbcdec.c:40:10: fatal error: 'sys/soundcard.h' file not found
       > #include <sys/soundcard.h>
       >          ^~~~~~~~~~~~~~~~~
       > 1 error generated.
       > make[1]: *** [Makefile:702: src/sbcdec.o] Error 1
       > make: *** [Makefile:455: all] Error 2
       For full logs, run 'nix log /nix/store/7fgvy28h32ggb8pnzq4hhp1msm19igkd-sbc-2.0.drv'.
error: 1 dependencies of derivation '/nix/store/b4z4s4sr04kljfjlilwlin071xvkz4ac-pipewire-1.2.3.drv' failed to build
error (ignored): error: cannot unlink '/private/tmp/nix-build-alsa-lib-1.2.11.drv-3/alsa-lib-1.2.11': Directory not empty
error (ignored): error: cannot unlink '/private/tmp/nix-build-attr-2.5.2.drv-0': Directory not empty
error (ignored): error: cannot unlink '/private/tmp/nix-build-linux-headers-6.9.drv-7/linux-6.9': Directory not empty
error: 1 dependencies of derivation '/nix/store/22bhfkdh150vyp4p1m51frfq652pdmfq-brave-1.69.162.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6n5gql3kcdq0lcvsp2hh4wlpzr0y9rqz-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dlnd9pvys7zylj2jf7x45pkwpdxjd31f-darwin-system-24.11.20240910.1355a0c+darwin5.f4f18f3.drv' failed to build
building the system configuration...
error: builder for '/nix/store/7fgvy28h32ggb8pnzq4hhp1msm19igkd-sbc-2.0.drv' failed with exit code 2;
       last 10 log lines:
       >   CCLD     src/sbcinfo
       >   CC       src/sbcdec.o
       > clang-16: warning: optimization flag '-fgcse-after-reload' is not supported [-Wignored-optimization-argument]
       > clang-16: warning: optimization flag '-funswitch-loops' is not supported [-Wignored-optimization-argument]
       > src/sbcdec.c:40:10: fatal error: 'sys/soundcard.h' file not found
       > #include <sys/soundcard.h>
       >          ^~~~~~~~~~~~~~~~~
       > 1 error generated.
       > make[1]: *** [Makefile:702: src/sbcdec.o] Error 1
       > make: *** [Makefile:455: all] Error 2
       For full logs, run 'nix log /nix/store/7fgvy28h32ggb8pnzq4hhp1msm19igkd-sbc-2.0.drv'.
error: 1 dependencies of derivation '/nix/store/b4z4s4sr04kljfjlilwlin071xvkz4ac-pipewire-1.2.3.drv' failed to build
error (ignored): error: cannot unlink '/private/tmp/nix-build-linux-headers-6.9.drv-8/linux-6.9': Directory not empty
error: 1 dependencies of derivation '/nix/store/22bhfkdh150vyp4p1m51frfq652pdmfq-brave-1.69.162.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6n5gql3kcdq0lcvsp2hh4wlpzr0y9rqz-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dlnd9pvys7zylj2jf7x45pkwpdxjd31f-darwin-system-24.11.20240910.1355a0c+darwin5.f4f18f3.drv' failed to build
```
## Additional context

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/Users/user/.nix-defexpr/channels/nixpkgs`

## Notify maintainers

@uskudnik
@rht
@jefflabonte
@nasirhm
@buckley310
@matteopacini

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361480
