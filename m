From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sweethome3d
Date: Tue, 12 Mar 2024 10:48:44 +0000
Message-ID: <295277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295277
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *sweethome3d.application*

### Build log

```
error: builder for '/nix/store/facj2cxp9klnjka42sx63kmsrgj0aimy-sweethome3d-application-7.2.drv' failed with exit code 1;
       last 10 log lines:
       >     [javac] /build/SweetHome3D-7.2-src/build.xml:68: warning: 'includeantruntime' was not set, defaulting to build.sysclasspath=last; set to false for repeatable builds
       >     [javac] Compiling 2 source files to /build/SweetHome3D-7.2-src/build/classes
       >     [javac] warning: [options] bootstrap class path not set in conjunction with -source 7
       >     [javac] error: Source option 7 is no longer supported. Use 8 or later.
       >     [javac] error: Target option 7 is no longer supported. Use 8 or later.
       >
       > BUILD FAILED
       > /build/SweetHome3D-7.2-src/build.xml:68: Compile failed; see the compiler error output for details.
       >
       > Total time: 0 seconds
       For full logs, run 'nix log /nix/store/facj2cxp9klnjka42sx63kmsrgj0aimy-sweethome3d-application-7.2.drv'.
```

### Notify maintainers

@edwtjo 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.18, NixOS, 24.05 (Uakari), 24.05.20240309.3030f18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/home/sam/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295277
