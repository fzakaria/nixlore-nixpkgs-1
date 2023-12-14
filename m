From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.5.0 -> 0.6.0
Date: Thu, 14 Dec 2023 09:36:44 +0000
Message-ID: <273438.c1855498988@nixpkgs.nixlore.dev>
In-Reply-To: <273438@nixpkgs.nixlore.dev>
References: <273438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273438#issuecomment-1855498988
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW note the [ofborg error](https://github.com/NixOS/nixpkgs/pull/273438/checks?check_run_id=19623185197) when building the source derivation:

```
error: hash mismatch in fixed-output derivation '/nix/store/a3mpl2rwip7i6r0dikmw5y4xii4c85g5-source.drv':
         specified: sha256-410DIdsPXKMxnBL+1KX/DIPktqoB/ZxgF5GXEiqLcbw=
            got:    sha256-u6oHZViPLUqISQY+5RWZLu/9aRYPw8BCKRsBGMyIxPM=
```
