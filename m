From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: Fix posix_spawn use on Darwin, Hurd, and other platforms
Date: Tue, 05 Dec 2023 08:04:26 +0000
Message-ID: <272047.c1840208938@nixpkgs.nixlore.dev>
In-Reply-To: <272047@nixpkgs.nixlore.dev>
References: <272047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272047#issuecomment-1840208938
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 272047` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- ghdl-llvm
- gnat11
- gnat11.info
- gnat11.man
- yosys-ghdl

  116 packages built:

- akku
- alire
- ao (libfive ,python311Packages.libfive)
- coreboot-toolchain.aarch64
- coreboot-toolchain.arm
- coreboot-toolchain.i386
- coreboot-toolchain.nds32le
- coreboot-toolchain.ppc64
- coreboot-toolchain.riscv
- coreboot-toolchain.x64
- dico
- disarchive
- emacsPackages.ada-mode
- fetch-scm
- freetalk
- gash
- gash-utils
- ghdl (ghdl-mcode)
- gnat (gnat12)
- gnat-bootstrap (gnat-bootstrap12)
- gnat-bootstrap11
- gnat.info (gnat12.info)
- gnat.man (gnat12.man)
- gnat13
- gnat13.info
- gnat13.man
- gnatcoll-core
- gnatcoll-db2ada
- gnatcoll-gmp
- gnatcoll-iconv
- gnatcoll-lzma
- gnatcoll-omp
- gnatcoll-postgres
- gnatcoll-python3
- gnatcoll-readline
- gnatcoll-sql
- gnatcoll-sqlite
- gnatcoll-syslog
- gnatcoll-xref
- gnatcoll-zlib
- gnatinspect
- gnome.aisleriot
- gnu-shepherd
- gnucash
- gprbuild
- gprbuild-boot
- guile (guile_3_0)
- guile-aspell
- guile-avahi
- guile-cairo
- guile-commonmark
- guile-config
- guile-fibers
- guile-gcrypt
- guile-git
- guile-gnutls
- guile-goblins
- guile-hall
- guile-json
- guile-lib
- guile-lzlib
- guile-lzma
- guile-ncurses
- guile-opengl
- guile-quickcheck
- guile-reader
- guile-sdl2
- guile-semver
- guile-sjson
- guile-sqlite3
- guile-ssh
- guile-zlib
- guile-zstd
- guile.dev (guile_3_0.dev)
- guile.info (guile_3_0.info)
- guix
- gwrap
- haunt
- kakounePlugins.kakoune-rainbow
- lepton-eda
- libchop
- libctl
- libmatheval
- lsh
- mcron
- ocserv
- pinentry-rofi
- python310Packages.cocotb
- python310Packages.cocotb.dist
- python310Packages.libfive
- python310Packages.meep
- python310Packages.myhdl
- python310Packages.myhdl.dist
- python311Packages.cocotb
- python311Packages.cocotb.dist
- python311Packages.meep
- python311Packages.myhdl
- python311Packages.myhdl.dist
- scheme-bytestructures
- skribilo
- slibGuile
- spark2014
- trackballs
- weechat
- weechat-unwrapped
- weechat-unwrapped.guile
- weechat-unwrapped.lua
- weechat-unwrapped.man
- weechat-unwrapped.perl
- weechat-unwrapped.php
- weechat-unwrapped.python
- weechat-unwrapped.ruby
- weechat-unwrapped.tcl
- xbindkeys
- xmlada
- zrythm
