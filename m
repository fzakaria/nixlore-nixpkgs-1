From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Sat, 23 Mar 2024 11:22:43 +0000
Message-ID: <289664.c2016458526@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#issuecomment-2016458526
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> nix run nixpkgs#pnpm-lock-export -- --schema yarn.lock@v1
> ```
> 
> **Edit:** Oh I'm sorry - I finally saw the comment:
> 
> > To generate the Yarn lockfile, run `yarn install`.

If `pnpm-lock-export` works on this package, I'd recommend using it as it would allow us to use the same version of the packages as upstream specified.
