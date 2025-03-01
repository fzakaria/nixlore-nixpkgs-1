From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: servo
Date: Sat, 01 Mar 2025 17:26:06 +0000
Message-ID: <386088.c2692328724@nixpkgs.nixlore.dev>
In-Reply-To: <386088@nixpkgs.nixlore.dev>
References: <386088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386088#issuecomment-2692328724
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your update suffers from a similar issue:
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/32gli853in6n81ylh2wsm4w17faxh15i-source.drv':
>         likely URL: https://github.com/servo/servo/archive/0065e63190dba501d23c16759a2a1ea1e8f15cd8.tar.gz
>          specified: sha256-5VvKGNBJ+1bWW9XcXk0DU0owBmdkTpX8voAVO4QMdrQ=
>             got:    sha256-pvH01rNQrR0cX8NXQHjwL0w9IDK+cMFkd5OKthaOV3c=
> ```

I'm getting that hash now as well, but https://github.com/NixOS/nixpkgs/pull/386145/ gets yet another hash.
