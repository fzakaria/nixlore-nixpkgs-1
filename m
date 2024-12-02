From: "bestlem" <bestlem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs fails with libgccjit.so: error invoking gcc driver
Date: Mon, 02 Dec 2024 16:25:37 +0000
Message-ID: <360412.c2512045486@nixpkgs.nixlore.dev>
In-Reply-To: <360412@nixpkgs.nixlore.dev>
References: <360412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360412#issuecomment-2512045486
X-GitHub-Login: bestlem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my emacs 29 in my setup code so not a simple case.
the error is slightly clearer that it is a Darwin issue. with the -lSystem error.

From *Async)native-compile-log*
```
Compiling /Users/mark/.emacs.d/site-lisp/Third-party-modified/lispy-mnemonic.el...
ld: library not found for -lSystem
libgccjit.so: error: error invoking gcc driver
/Users/mark/.emacs.d/site-lisp/Third-party-modified/lispy-mnemonic.el: Error: Internal native compiler error failed to compile
Compilation finished.
```
