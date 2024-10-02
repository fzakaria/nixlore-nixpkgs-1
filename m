From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.dkjson: fix hashes
Date: Wed, 02 Oct 2024 12:51:34 +0000
Message-ID: <333779.c2388570262@nixpkgs.nixlore.dev>
In-Reply-To: <333779@nixpkgs.nixlore.dev>
References: <333779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333779#issuecomment-2388570262
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how is it possible that I get this mismatch when I try to build 

```nix
nom build github:nixos/nixpkgs/nixpkgs-unstable#vimPlugins.neotest
```
have I missed something? This should very well be on `nixpkgs-unstable` by now and the nixpkgs PR tracker agrees but I still get this hash mismatch... 
```
error: hash mismatch in fixed-output derivation '/nix/store/fm1d0x9crjlln5d3drp9pvlyrs5i6n4h-dkjson-2.8.tar.gz.drv':
        likely URL: http://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz
         specified: sha256-CfpgoEECteMiqwa51Zt6oPKcChnHVCFfikHzoWT5SUs=
            got:    sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=
```
