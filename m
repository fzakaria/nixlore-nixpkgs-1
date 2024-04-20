From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.adzero.vscode-sievehighlight: init 1.0.6
Date: Sat, 20 Apr 2024 19:22:01 +0000
Message-ID: <305535.c2067761212@nixpkgs.nixlore.dev>
In-Reply-To: <305535@nixpkgs.nixlore.dev>
References: <305535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305535#issuecomment-2067761212
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>       at /ofborg/checkout/2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/pkgs/build-support/cc-wrapper/default.nix:287:12:
>
>          286|     inherit bintools;
>          287|     inherit cc libc libcxx nativeTools nativeLibc nativePrefix isGNU isClang;
>             |            ^
>          288|
>
>       error: attribute 'cxxabi' missing

Can you re-fetch master and rebase? Eval is failing.
