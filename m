From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mars: cleanup
Date: Thu, 13 Mar 2025 09:20:39 +0000
Message-ID: <389383.rc1993096660@nixpkgs.nixlore.dev>
In-Reply-To: <389383.patch.fc12525b0c9e@nixpkgs.nixlore.dev>
References: <389383@nixpkgs.nixlore.dev> <389383.patch.fc12525b0c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389383#discussion_r1993096660
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mars/package.nix b/pkgs/by-name/ma/mars/package.nix
> @@ -39,12 +44,15 @@ stdenv.mkDerivation rec {
> [...]
>      homepage = "https://mars-game.sourceforge.net/";
>      description = "Game about fighting with ships in a 2D space setting";
> -    license = licenses.gpl3Plus;
> -    maintainers = [ maintainers.astsmtl ];
> -    platforms = platforms.linux;
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = [ lib.maintainers.astsmtl ];
> +    platforms = lib.platforms.linux;

No `mainProgram` ?
