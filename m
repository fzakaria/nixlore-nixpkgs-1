From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circt: 1.73 -> 1.74
Date: Fri, 03 May 2024 14:37:34 +0000
Message-ID: <308512.c2093153996@nixpkgs.nixlore.dev>
In-Reply-To: <308512@nixpkgs.nixlore.dev>
References: <308512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308512#issuecomment-2093153996
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 308512` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- circt
- circt.dev
- circt.lib

[circt.log](https://github.com/NixOS/nixpkgs/files/15201377/circt.log)
> Failed Tests (3):
>  CIRCT :: Dialect/SMT/basic.mlir
>  CIRCT :: circt-lec/comb.mlir
>  CIRCT :: circt-lec/hw.mlir
