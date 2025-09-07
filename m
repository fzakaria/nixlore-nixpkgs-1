From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscriptenPackages.gmp: init; emscriptenPackages.mpfr: init
Date: Sun, 07 Sep 2025 21:14:39 +0000
Message-ID: <329163.c3264062864@nixpkgs.nixlore.dev>
In-Reply-To: <329163@nixpkgs.nixlore.dev>
References: <329163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329163#issuecomment-3264062864
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x86_64-linux` fails with:

```
…
  checking if m4wrap produces spurious output... no
  checking how to switch to text section... .text
  checking how to switch to data section... .data
  checking for assembler label suffix... configure: error: Cannot determine label suffix
  emconfigure: error: './configure --build=x86_64-unknown-linux-gnu --disable-assembly --enable-cxx --prefix=/nix/store/xwnk696wsr092il8nmqj2vmxchyi34mq-emscripten-gmp-with-cxx-6.3.0' failed (returned 1)
```
