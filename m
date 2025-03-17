From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: 1.6.1 -> 1.7.0; enable TBB multi-threading support
Date: Mon, 17 Mar 2025 17:02:48 +0000
Message-ID: <390458.rc1999250370@nixpkgs.nixlore.dev>
In-Reply-To: <390458.rc1999246775@nixpkgs.nixlore.dev>
References: <390458@nixpkgs.nixlore.dev> <390458.rc1999246775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390458#discussion_r1999250370
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
> @@ -33,7 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
>        asl20
>        cc0
>      ];
> -    maintainers = with lib.maintainers; [ fgaz ];
> +    maintainers = with lib.maintainers; [
> +      fgaz
> +      silvanshade

Oops, yeah I missed that. Will fix.
