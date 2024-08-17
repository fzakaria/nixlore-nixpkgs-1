From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Sat, 17 Aug 2024 23:51:58 +0000
Message-ID: <335342.rc1720860827@nixpkgs.nixlore.dev>
In-Reply-To: <335342.r2244171428@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev> <335342.r2244171428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#discussion_r1720860827
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
> @@ -32,6 +33,14 @@ rustPlatform.buildRustPackage {
>      SystemConfiguration
>    ]);
>  
> +  patches = [
> +    # Part of https://github.com/zhaofengli/attic/pull/159

- https://github.com/zhaofengli/attic/pull/159

This PR mentions that 24.05 doesn't have Nix 2.24. We should backport that in order to make situations like this less onerous -- and now that there's a proposal to make 2.24 the next stable, _not_ having it in 24.05 is pretty constraining.
