From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glycin-loaders: 1.0.1 -> 1.1.1
Date: Thu, 17 Oct 2024 22:44:09 +0000
Message-ID: <349368.c2420745808@nixpkgs.nixlore.dev>
In-Reply-To: <349368@nixpkgs.nixlore.dev>
References: <349368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349368#issuecomment-2420745808
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lcms2 is only listed for testing but is required to build

```
error: builder for '/nix/store/szap8hxrvql7sbadfv25lhwxklh6v7xl-glycin-loaders-1.1.1.drv' failed with exit code 1;
       last 25 log lines:
       > Build type: native build
       > Project name: glycin
       > Project version: 1.1.1
       > C compiler for the host machine: gcc (gcc 13.3.0 "gcc (GCC) 13.3.0")
       > C linker for the host machine: gcc ld.bfd 2.43.1
       > Rust compiler for the host machine: rustc -C linker=gcc (rustc 1.81.0)
       > Rust linker for the host machine: rustc -C linker=gcc ld.bfd 2.43.1
       > Host machine cpu family: x86_64
       > Host machine cpu: x86_64
       > Program cargo found: YES (/nix/store/ah5cxpc32p9zd5gal7lgfv5kq2ipjqa8-cargo-1.81.0/bin/cargo)
       > Found pkg-config: YES (/nix/store/946chn5ja4yrvnnc5izwv792cc57xpy8-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
       > Run-time dependency libseccomp found: YES 2.5.5
       > Run-time dependency libheif found: YES 1.18.2
       > Run-time dependency libjxl found: YES 0.11.0
       > Run-time dependency librsvg-2.0 found: YES 2.58.3
       > Run-time dependency cairo found: YES 1.18.2
       > Run-time dependency gio-2.0 found: YES 2.82.1
       > Run-time dependency gtk4 found: YES 4.16.3
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency lcms2 found: NO (tried pkgconfig)
       >
       > loaders/meson.build:23:2: ERROR: Dependency "lcms2" not found, tried pkgconfig
       >
       > A full log can be found at /build/glycin-1.1.1/build/meson-logs/meson-log.txt
```
