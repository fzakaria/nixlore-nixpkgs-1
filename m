From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: fix build for pypy
Date: Sun, 21 Jul 2024 17:19:01 +0000
Message-ID: <328711.c2241717812@nixpkgs.nixlore.dev>
In-Reply-To: <328711@nixpkgs.nixlore.dev>
References: <328711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328711#issuecomment-2241717812
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres any idea on ofborg eval issue?

```
       error: attribute 'libllvm' missing

       at /ofborg/checkout/2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/development/interpreters/python/cpython/default.nix:162:5:

          161|   ] ++ optionals (stdenv.cc.isClang && (!stdenv.hostPlatform.useAndroidPrebuilt or false) && (enableLTO || enableOptimizations)) [
          162|     stdenv.cc.cc.libllvm.out
             |     ^
          163|   ];
```
