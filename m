From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] default-gcc-version: 12 -> 13 if !isDarwin && !isAarch64
Date: Thu, 07 Dec 2023 04:44:50 +0000
Message-ID: <268097.c1844373690@nixpkgs.nixlore.dev>
In-Reply-To: <268097@nixpkgs.nixlore.dev>
References: <268097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268097#issuecomment-1844373690
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does that help?

Indeed it did!
 
> Does it build now?

Indeed it does!

```
nix@moore:/git/work/pr/gcc/bump13$ git rev-parse HEAD
195e99083c124b1ca2cc731d8f6650eb25150b1e
nix@moore:/git/work/pr/gcc/bump13$ nix-build . -A python3Packages.pycairo
/nix/store/h58q2yi1yincy4d909mwkg61k5w5kyxq-python3.11-pycairo-1.24.0
```
