From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Mon, 11 Dec 2023 23:45:07 +0000
Message-ID: <270537.rc1423243877@nixpkgs.nixlore.dev>
In-Reply-To: <270537.rc1421852940@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.rc1421852940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1423243877
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -148,10 +159,131 @@ in
> [...]
> +        }
> +      )
> +      => { ... }
> +
> +    Type:
> +      packagesFromDirectory :: AttrSet -> AttrSet
> +  */
> +  packagesFromDirectory =

Done, chose `packagesFromDirectoryRecursive` to match (e.g.) `filterAttrsRecursive`.
