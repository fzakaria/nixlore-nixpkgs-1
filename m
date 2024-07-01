From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: 3.0.9 -> 3.0.10
Date: Mon, 01 Jul 2024 07:45:05 +0000
Message-ID: <323532.c2199464167@nixpkgs.nixlore.dev>
In-Reply-To: <323532@nixpkgs.nixlore.dev>
References: <323532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323532#issuecomment-2199464167
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 323532` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  10 packages failed to build:

- ao (libfive ,python311Packages.libfive)
- coreboot-toolchain.aarch64
- coreboot-toolchain.riscv
- gnat11
- gnat11.info
- gnat11.man
- python311Packages.abjad
- python311Packages.abjad.dist
- python312Packages.abjad
- python312Packages.abjad.dist

  159 packages built:

- akku
- alire
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- clevis
- clevis.man
- coreboot-toolchain.arm
- coreboot-toolchain.i386
- coreboot-toolchain.nds32le
- coreboot-toolchain.ppc64
- coreboot-toolchain.x64
- denemo
- dico
- disarchive
- disorderfs
- eepers
- emacsPackages.ada-mode
- fetch-scm
- freetalk
- frescobaldi
- frescobaldi.dist
- gash
- gash-utils
- ghdl (ghdl-mcode)
- ghdl-llvm
- gnat (gnat12 ,gnat12Packages.gnat ,gnatPackages.gnat)
- gnat-bootstrap (gnat-bootstrap12)
- gnat-bootstrap11
- gnat.info (gnat12.info ,gnat12Packages.gnat.info ,gnatPackages.gnat.info)
- gnat.man (gnat12.man ,gnat12Packages.gnat.man ,gnatPackages.gnat.man)
- gnatPackages.gnatcoll-core (gnat12Packages.gnatcoll-core)
- gnatPackages.gnatcoll-db2ada (gnat12Packages.gnatcoll-db2ada)
- gnatPackages.gnatcoll-gmp (gnat12Packages.gnatcoll-gmp)
- gnatPackages.gnatcoll-iconv (gnat12Packages.gnatcoll-iconv)
- gnatPackages.gnatcoll-lzma (gnat12Packages.gnatcoll-lzma)
- gnatPackages.gnatcoll-omp (gnat12Packages.gnatcoll-omp)
- gnatPackages.gnatcoll-postgres (gnat12Packages.gnatcoll-postgres)
- gnatPackages.gnatcoll-python3 (gnat12Packages.gnatcoll-python3)
- gnatPackages.gnatcoll-readline (gnat12Packages.gnatcoll-readline)
- gnatPackages.gnatcoll-sql (gnat12Packages.gnatcoll-sql)
- gnatPackages.gnatcoll-sqlite (gnat12Packages.gnatcoll-sqlite)
- gnatPackages.gnatcoll-syslog (gnat12Packages.gnatcoll-syslog)
- gnatPackages.gnatcoll-xref (gnat12Packages.gnatcoll-xref)
- gnatPackages.gnatcoll-zlib (gnat12Packages.gnatcoll-zlib)
- gnatPackages.gnatinspect (gnat12Packages.gnatinspect)
- gnatprove (gnatPackages.gnatprove)
- gprbuild (gnatPackages.gprbuild)
- gnatPackages.gprbuild-boot (gnat12Packages.gprbuild-boot)
- gnatPackages.xmlada (gnat12Packages.xmlada)
- gnat13 (gnat13Packages.gnat)
- gnat13.info (gnat13Packages.gnat.info)
- gnat13.man (gnat13Packages.gnat.man)
- gnat13Packages.gnatcoll-core
- gnat13Packages.gnatcoll-db2ada
- gnat13Packages.gnatcoll-gmp
- gnat13Packages.gnatcoll-iconv
- gnat13Packages.gnatcoll-lzma
- gnat13Packages.gnatcoll-omp
- gnat13Packages.gnatcoll-postgres
- gnat13Packages.gnatcoll-python3
- gnat13Packages.gnatcoll-readline
- gnat13Packages.gnatcoll-sql
- gnat13Packages.gnatcoll-sqlite
- gnat13Packages.gnatcoll-syslog
- gnat13Packages.gnatcoll-xref
- gnat13Packages.gnatcoll-zlib
- gnat13Packages.gnatinspect
- gnat13Packages.gnatprove
- gnat13Packages.gprbuild
- gnat13Packages.gprbuild-boot
- gnat13Packages.xmlada
- gnat14
- gnat14.info
- gnat14.man
- gnome.aisleriot
- gnu-shepherd
- gnucash
- guile (guile_3_0)
- guile-aspell
- guile-avahi
- guile-cairo
- guile-chickadee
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
- rep (kakounePlugins.rep)
- lepton-eda
- libchop
- libctl
- libmatheval
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- lsh
- luksmeta
- mcron
- ocserv
- pinentry-rofi
- powerjoular
- python311Packages.cocotb
- python311Packages.cocotb.dist
- python311Packages.meep
- python311Packages.myhdl
- python311Packages.myhdl.dist
- python312Packages.cocotb
- python312Packages.cocotb.dist
- python312Packages.libfive
- python312Packages.meep
- python312Packages.myhdl
- python312Packages.myhdl.dist
- scheme-bytestructures
- skribilo
- slibGuile
- solfege
- tang
- tang.man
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
- yosys-ghdl
- zrythm
