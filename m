From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update papers, fix libspelling to have gktsourceview5 in propagatedBuildInputs
Date: Wed, 14 May 2025 07:33:59 +0000
Message-ID: <406778.rc2088270788@nixpkgs.nixlore.dev>
In-Reply-To: <406778.rc2087259755@nixpkgs.nixlore.dev>
References: <406778@nixpkgs.nixlore.dev> <406778.rc2087259755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406778#discussion_r2088270788
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libspelling/package.nix b/pkgs/by-name/li/libspelling/package.nix
> @@ -44,12 +44,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    gtksourceview5
>      enchant
>      icu
>      libsysprof-capture
>    ];
>  
> +  propagatedBuildInputs = [
> +    gtksourceview5

done
