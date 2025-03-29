From: "inarlett" <inarlett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: scilab-bin
Date: Sat, 29 Mar 2025 01:19:13 +0000
Message-ID: <394158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394158
X-GitHub-Login: inarlett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

using flake and homemanager both,add scilab-bin to homemanager nix file,under home.packages.then run `sudo nixos-rebuild switch --flake .#user-desktop`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Relevant log output

```console
building the system configuration...
error: builder for '/nix/store/s559lvamh4b4wlsbf6506zpkqgn13v06-scilab-bin-6.1.1.drv' failed with exit code 1;
       last 25 log lines:
       > searching for dependencies of /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/libawt.so
       >     libjvm.so -> found: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/server
       >     libjava.so -> found: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64
       > setting RPATH to: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/server:/nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64
       > searching for dependencies of /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/libjaas_unix.so
       > searching for dependencies of /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/liblcms.so
       >     libawt.so -> found: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64
       >     libjava.so -> found: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64
       >     libjvm.so -> found: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/server
       > setting RPATH to: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64:/nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/server
       > searching for dependencies of /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/libjawt.so
       >     libawt.so -> found: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64
       >     libawt_xawt.so -> found: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64
       >     libjava.so -> found: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64
       >     libjvm.so -> found: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/server
       > setting RPATH to: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64:/nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/server
       > searching for dependencies of /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/libzip.so
       >     libjvm.so -> found: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/server
       >     libjava.so -> found: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64
       > setting RPATH to: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/server:/nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64
       > searching for dependencies of /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/server/libjvm.so
       > searching for dependencies of /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/jli/libjli.so
       > auto-patchelf: 0 dependencies could not be satisfied
       > ERROR: noBrokenSymlinks: the symlink /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/server/libjsig.debuginfo points to a missing target: /nix/store/haf2zfwj4yjk3ij2i0ibf524s39igv3a-scilab-bin-6.1.1/thirdparty/java/lib/amd64/libjsig.debuginfo
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
       For full logs, run 'nix log /nix/store/s559lvamh4b4wlsbf6506zpkqgn13v06-scilab-bin-6.1.1.drv'.
error: 1 dependencies of derivation '/nix/store/nnzm4mri7w6r0gd54rxy5zbmaz23bpxz-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q580idgkw2i35jvvjkvzlpqc0rndpimw-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f90zfbwrx6jxz96r8bycc20cnhynfzii-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k86zz24q01gysqxfzzl2w073b4myac30-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vvbc19a0hdsxq8visjcddzfgs8vj7di7-nixos-system-inf-desktop-25.05.20250322.1e5b653.drv' failed to build
```

### Additional context

No response

### System metadata

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/q6cw1frrx8p4qjhbvxzsnzbhp58nasid-nix-info
copying path '/nix/store/q6cw1frrx8p4qjhbvxzsnzbhp58nasid-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250322.1e5b653`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/home/inf/.nix-defexpr/channels/nixpkgs`

- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394158
