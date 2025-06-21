From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb_2021: 2021.13.0 -> 2021.12.0
Date: Sat, 21 Jun 2025 13:43:33 +0000
Message-ID: <418720.rc2160042087@nixpkgs.nixlore.dev>
In-Reply-To: <418720.patch.b3f406280660@nixpkgs.nixlore.dev>
References: <418720@nixpkgs.nixlore.dev> <418720.patch.b3f406280660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418720#discussion_r2160042087
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tb/tbb_2021/package.nix b/pkgs/by-name/tb/tbb_2021/package.nix
> @@ -9,7 +9,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "tbb";
> -  version = "2021.13.0";
> +  version = "2021.12.0";

There is another PR that needs `2021.13.0` so rolling back to `2021.12.0` isn't a good permanent fix:

https://github.com/NixOS/nixpkgs/pull/415996
