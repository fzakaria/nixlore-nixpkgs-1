From: "kaelte" <kaelte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2Packages.pack: init at 2024-02-07
Date: Thu, 05 Dec 2024 20:08:22 +0000
Message-ID: <344109.c2521294662@nixpkgs.nixlore.dev>
In-Reply-To: <344109@nixpkgs.nixlore.dev>
References: <344109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344109#issuecomment-2521294662
X-GitHub-Login: kaelte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have installed `idris2Packages.pack` and some more on NixOS 24.11:
```
gmp # GNU multiple precision arithmetic library
idris2 # A purely functional programming language with first class types
idris2Packages.idris2Api # Idris2 Compiler API Library
idris2Packages.idris2Lsp # Language Server for Idris2
idris2Packages.pack # An Idris2 Package Manager with Curated Package Collections
```
but I cannot update:
```
~ pack update
...
In file included from casts.c:1:
In file included from ./casts.h:3:
In file included from ./cBackend.h:8:
./_datatypes.h:3:10: fatal error: 'gmp.h' file not found
    3 | #include <gmp.h>
      |          ^~~~~~~
1 error generated.
make[2]: *** [<eingebaut>: casts.o] Fehler 1
[ build ] make[2]: Verzeichnis „/home/klt/.pack/.tmp0/idris2-compiler/support/refc“ wird verlassen
make[1]: *** [Makefile:11: build-refc] Fehler 2
[ build ] make[1]: Verzeichnis „/home/klt/.pack/.tmp0/idris2-compiler/support“ wird verlassen
make: *** [Makefile:176: /home/klt/.pack/.tmp0/idris2-compiler/support/c/libidris2_support.so] Fehler 2
[ fatal ] Error when executing system command.
          Command: "make" "support" "PREFIX=/home/klt/.pack/install/f840d1b771be59000b478780dcfc1dfa2bfde624/idris2" "SCHEME=scheme"
          Error code: 2
```
Where can I get `gmp.h` from?
