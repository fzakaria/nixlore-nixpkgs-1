From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neko: 2.3.0 -> 2.4.1, modernize
Date: Mon, 26 May 2025 20:54:17 +0000
Message-ID: <411071.rc2107844703@nixpkgs.nixlore.dev>
In-Reply-To: <411071.rc2107651812@nixpkgs.nixlore.dev>
References: <411071@nixpkgs.nixlore.dev> <411071.rc2107651812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411071#discussion_r2107844703
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neko/package.nix b/pkgs/by-name/ne/neko/package.nix
> @@ -73,23 +65,25 @@ stdenv.mkDerivation rec {
> [...]
> -      maintainers.marcweber
> -      maintainers.locallycompact
> +    maintainers = with lib.maintainers; [
> +      marcweber
> +      locallycompact
>      ];
> -    platforms = platforms.linux ++ platforms.darwin;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

done
