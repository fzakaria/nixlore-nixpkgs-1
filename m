From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb_2021: 2021.13.0 -> 2021.12.0
Date: Sat, 21 Jun 2025 13:59:51 +0000
Message-ID: <418720.rc2160045763@nixpkgs.nixlore.dev>
In-Reply-To: <418720.rc2160042087@nixpkgs.nixlore.dev>
References: <418720@nixpkgs.nixlore.dev> <418720.rc2160042087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418720#discussion_r2160045763
X-GitHub-Login: Prince213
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

I think we should fix Nix first.  Maybe we could update blender to use tbb_2022.
