From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: Fix posix_spawn use on Darwin, Hurd, and other platforms
Date: Mon, 04 Dec 2023 15:15:31 +0000
Message-ID: <272047.c1838858277@nixpkgs.nixlore.dev>
In-Reply-To: <272047@nixpkgs.nixlore.dev>
References: <272047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272047#issuecomment-1838858277
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 272047` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- ao (python311Packages.libfive)
- dico
- disarchive
- guile-git
- guile-goblins
- guile-lzma
- guile-ncurses
- python310Packages.libfive

  48 packages built:

- akku
- fetch-scm
- freetalk
- gash
- gash-utils
- gnu-shepherd
- guile
- guile-aspell
- guile-avahi
- guile-cairo
- guile-commonmark
- guile-config
- guile-fibers
- guile-gcrypt
- guile-gnutls
- guile-hall
- guile-json
- guile-lib
- guile-lzlib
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
- guile.dev
- guile.info
- haunt
- kakounePlugins.kakoune-rainbow
- libctl
- libmatheval
- mcron
- scheme-bytestructures
- skribilo
- slibGuile
- weechat
- weechat-unwrapped
- weechat-unwrapped.guile
- weechat-unwrapped.lua
- weechat-unwrapped.man
- weechat-unwrapped.perl
- weechat-unwrapped.python
- weechat-unwrapped.ruby
- weechat-unwrapped.tcl
