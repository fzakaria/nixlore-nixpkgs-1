From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: 4.4.0 -> 5.1.0
Date: Tue, 17 Jun 2025 16:16:31 +0000
Message-ID: <417561.rc2152669762@nixpkgs.nixlore.dev>
In-Reply-To: <417561.rc2152555724@nixpkgs.nixlore.dev>
References: <417561@nixpkgs.nixlore.dev> <417561.rc2152555724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417561#discussion_r2152669762
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nominatim/package.nix b/pkgs/by-name/no/nominatim/package.nix
> @@ -1,89 +1,76 @@
> [...]
>      homepage = "https://nominatim.org/";
> -    license = licenses.gpl2Plus;
> -    platforms = platforms.unix;
> -    maintainers = [ maintainers.mausch ];
> +    license = lib.licenses.gpl2Plus;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ mausch ];
> +    teams = [ lib.teams.geospatial ];

Done in https://github.com/NixOS/nixpkgs/pull/417561/commits/642d1e2223793447c70790f28ac660c341eb0da7 . Thanks.
