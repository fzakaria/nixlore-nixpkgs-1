From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond, denemo: migrate to guile 3
Date: Tue, 02 Jan 2024 04:46:40 +0000
Message-ID: <276174.c1873617275@nixpkgs.nixlore.dev>
In-Reply-To: <276174@nixpkgs.nixlore.dev>
References: <276174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276174#issuecomment-1873617275
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `lilypond` on `x86_64-linux` (NixOS 23.11):
```
lilypond> configure: WARNING: unrecognized options: --disable-static, --with-urwotf-dir, --with-texgyre-dir
lilypond> 
lilypond> WARNING: Please consider installing optional programs or files:  extractpdfmark (Using GhostScript >= 9.20 together with extractpdfmark can significantly reduce the size of the final PDF files.) pltotf
lilypond> 
lilypond> See INSTALL.txt for more information on how to build LilyPond
lilypond> 
lilypond> Type:
lilypond>     make all       to build LilyPond
lilypond>     make install   to install LilyPond
lilypond>     make help      to see all possible targets
lilypond> 
lilypond> Edit local.make for local Makefile overrides.
lilypond> 
lilypond> See INSTALL.txt and README.md for more information
```
Otherwise it builds fine and works as expected on a personal project. Those warnings were not introduced by this PR.
```
λ lilypond --version
GNU LilyPond 2.24.3 (running Guile 3.0)

Copyright (c) 1996--2023 by
  Han-Wen Nienhuys <hanwen@xs4all.nl>
  Jan Nieuwenhuizen <janneke@gnu.org>
  and others.

This program is free software.  It is covered by the GNU General Public
License and you are welcome to change it and/or distribute copies of it
under certain conditions.  Invoke as `lilypond --warranty' for more
information.
```
