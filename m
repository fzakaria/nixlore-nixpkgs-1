From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: 3.11 -> 3.12
Date: Sun, 27 Apr 2025 10:34:50 +0000
Message-ID: <397374.c2833377895@nixpkgs.nixlore.dev>
In-Reply-To: <397374@nixpkgs.nixlore.dev>
References: <397374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397374#issuecomment-2833377895
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried applying https://git.savannah.gnu.org/cgit/gnulib.git/commit/?id=d9083a4cc638cf9c7dfc3cc534a7c6b4debf50ab but it didn't work:
```
configurePhase completed in 38 seconds
Running phase: buildPhase
build flags: SHELL=/nix/store/razasrvdg7ckplfmvdxv4ia3wbayr94s-bootstrap-tools/bin/bash
CDPATH="${ZSH_VERSION+.}:" && cd . && /nix/store/razasrvdg7ckplfmvdxv4ia3wbayr94s-bootstrap-tools/bin/bash '/build/diffutils-3.12/build-aux/missing' aclocal-1.17 -I m4
/build/diffutils-3.12/build-aux/missing: line 85: aclocal-1.17: command not found
WARNING: 'aclocal-1.17' is missing on your system.
         You should only need it if you modified 'acinclude.m4' or
         'configure.ac' or m4 files included by 'configure.ac'.
make: *** [Makefile:2427: aclocal.m4] Error 127
/nix/store/crkhpj8gxy7y1sfnnf9lfjwsd53mrzzz-bootstrap-stage4-stdenv-linux/setup: line 1807: pop_var_context: head of shell_variables not a function context
/nix/store/crkhpj8gxy7y1sfnnf9lfjwsd53mrzzz-bootstrap-stage4-stdenv-linux/setup: line 1: pop_var_context: head of shell_variables not a function context
```
