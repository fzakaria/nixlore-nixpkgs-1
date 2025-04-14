From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencore-amr: adjust homepage to have index-able URL
Date: Mon, 14 Apr 2025 12:06:53 +0000
Message-ID: <396569.rc2042005896@nixpkgs.nixlore.dev>
In-Reply-To: <396569.patch.faa2390fdfe9@nixpkgs.nixlore.dev>
References: <396569@nixpkgs.nixlore.dev> <396569.patch.faa2390fdfe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396569#discussion_r2042005896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencore-amr/package.nix b/pkgs/by-name/op/opencore-amr/package.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    meta = {
> -    homepage = "https://opencore-amr.sourceforge.io/";
> +    homepage = "https://sourceforge.net/projects/opencore-amr/";

I am going to accept this since the website returns a 302 to the sourceforge page
