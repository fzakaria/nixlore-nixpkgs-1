From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Mon, 09 Jun 2025 04:00:14 +0000
Message-ID: <308395.rc2134993321@nixpkgs.nixlore.dev>
In-Reply-To: <308395.rc2134646874@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev> <308395.rc2134646874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#discussion_r2134993321
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
> @@ -2,196 +2,439 @@
> [...]
> +          ];
> +          hash = "sha256-vQ8HZqwICB3CUGQW8NwEWGVA3anUbCOdj3BEV3lLLpk=";
> +        };
> +        "pak128.german" = {
> +          url = "https://pak128-german.de/PAK128.german_2.3_beta.zip";
> +          prefix = "/PAK128.german";
> +          hash = "sha256-anWImSrS5ayjYzqVV7MY2VZ4dD/jLkhaavcZaufre+k=";
> +        };

ooh. good catch. [their README](https://www.pak128-german.de/inc/readme.html) also recommends `2.4` for Simutrans `124.3.1`; i used 2.3 here because [that's what's included in the game by default](https://github.com/simutrans/simutrans/blob/923ecf7256474d58df6643e2a12e5a557a9dc2a2/tools/get_pak.sh#L218)
