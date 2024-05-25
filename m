From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bqn: update
Date: Sat, 25 May 2024 14:19:22 +0000
Message-ID: <311543.c2131288439@nixpkgs.nixlore.dev>
In-Reply-To: <311543@nixpkgs.nixlore.dev>
References: <311543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311543#issuecomment-2131288439
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error:

> cbqn-standalone> jit/nvm.c
> cbqn-standalone> utils/ryu.c
> cbqn-standalone> utils/utf.c
> cbqn-standalone> utils/hash.c
> cbqn-standalone> utils/file.c
> cbqn-standalone> utils/mut.c
> cbqn-standalone> utils/each.c
> cbqn-standalone> utils/bits.c
> cbqn-standalone> [0.0] genArithTables.bqn
> cbqn-standalone> /build/source/src/singeli/src/squeeze.singeli:10:
> cbqn-standalone> def anySNaN{M, x:T if eltype{T}==u64} = {
> cbqn-standalone> |          ^
> cbqn-standalone> |          params
> cbqn-standalone> define     lambda
> cbqn-standalone> Expected "}" but saw "if"
> cbqn-standalone> /build/source/src/singeli/src/cmp.singeli:19:
> cbqn-standalone> Error: Fork processing "squeeze.singeli" died
> cbqn-standalone> def pathAS{dst, len, T, op, x if issigned{T}} = {
> cbqn-standalone> |         ^
> cbqn-standalone> |         params
> cbqn-standalone> define    lambda
> cbqn-standalone> Expected "}" but saw "if"
> cbqn-standalone> /build/source/src/singeli/src/select.singeli:1:
> cbqn-standalone> if_inline (hasarch{'AVX2'}) {
> cbqn-standalone> /build/source/src/singeli/src/count.singeli:1:
> cbqn-standalone> ^
> cbqn-standalone> body
> cbqn-standalone> include './base'
> cbqn-standalone> Expected separator
> cbqn-standalone> ^
> cbqn-standalone> body
> cbqn-standalone> Expected separator
> cbqn-standalone> /build/source/src/singeli/src/slash.singeli:1:
> cbqn-standalone> include './base'
> cbqn-standalone> ^
> cbqn-standalone> body
> cbqn-standalone> Expected separator
> cbqn-standalone> Error: Fork processing "cmp.singeli" died
> cbqn-standalone> /build/source/src/singeli/src/bins.singeli:1:
> cbqn-standalone> include './base'
> cbqn-standalone> ^
> cbqn-standalone> body
> cbqn-standalone> Expected separator
> cbqn-standalone> Error: Fork processing "select.singeli" died
> cbqn-standalone> Error: Fork processing "slash.singeli" died
> cbqn-standalone> Error: Fork processing "bins.singeli" died
> cbqn-standalone> /build/source/src/singeli/src/replicate.singeli:25:
> cbqn-standalone>   def scan{ptr, len if width{T}<=32} = {
> cbqn-standalone>   |       ^
> cbqn-standalone>   |       params
> cbqn-standalone>   define  lambda
> cbqn-standalone> Expected "}" but saw "if"
> cbqn-standalone> Error: Fork processing "replicate.singeli" died
> cbqn-standalone> /build/source/src/singeli/src/base.singeli:27:
> cbqn-standalone> def andnot{a, b if anyNum{a} and anyNum{b}} = a & ~b
> cbqn-standalone> |         ^
> cbqn-standalone> |         params
> cbqn-standalone> define    lambda
> cbqn-standalone> Expected "}" but saw "if"
> cbqn-standalone> Error: Fork processing "monarith.singeli" died
> cbqn-standalone> /build/source/src/singeli/src/dyarith.singeli:9:
> cbqn-standalone> def rootty{T if isprim{T}} = T
> cbqn-standalone> |         ^
> cbqn-standalone> |         params
> cbqn-standalone> define    lambda
> cbqn-standalone> Expected "}" but saw "if"
> cbqn-standalone> Error: Fork processing "dyarith.singeli" died
> cbqn-standalone> [0.0] versionInfo.c
> cbqn-standalone> [0.1] group.c
> cbqn-standalone> [0.5] sfns.c
> cbqn-standalone> 4/64 in 0.5s; failed to build
> cbqn-standalone> make[1]: *** [makefile:85: to-bqn-build] Error 1
> cbqn-standalone> make: *** [makefile:7: o3] Error 2
> error: builder for '/nix/store/9m6vz43limd3rikij5d57glqjb7by9n4-cbqn-standalone-0.7.0.drv' failed with exit code 2;
>        last 25 log lines:
>        >
>        > Expected "}" but saw "if"
>        > Error: Fork processing "replicate.singeli" died
>        > /build/source/src/singeli/src/base.singeli:27:
>        > def andnot{a, b if anyNum{a} and anyNum{b}} = a & ~b
>        > |         ^
>        > |         params
>        > define    lambda
>        >
>        > Expected "}" but saw "if"
>        > Error: Fork processing "monarith.singeli" died
>        > /build/source/src/singeli/src/dyarith.singeli:9:
>        > def rootty{T if isprim{T}} = T
>        > |         ^
>        > |         params
>        > define    lambda
>        >
>        > Expected "}" but saw "if"
>        > Error: Fork processing "dyarith.singeli" died
>        > [0.0] versionInfo.c
>        > [0.1] group.c
>        > [0.5] sfns.c
>        > 4/64 in 0.5s; failed to build
>        > make[1]: *** [makefile:85: to-bqn-build] Error 1
>        > make: *** [makefile:7: o3] Error 2
>        For full logs, run 'nix log /nix/store/9m6vz43limd3rikij5d57glqjb7by9n4-cbqn-standalone-0.7.0.drv'.
> error: 1 dependencies of derivation '/nix/store/5xbxgcy7kwgx6schsx630b52l07b0h6l-cbqn-0.7.0.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/3bsknzghfb4fy4ldilaj6x1rg7nqbi94-cbqn-0.7.0.drv' failed to build
>

0.7.0 is no way.
