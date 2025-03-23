From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redocly: 1.29.0 -> 1.34.0
Date: Sun, 23 Mar 2025 08:32:25 +0000
Message-ID: <391700.rc2009047436@nixpkgs.nixlore.dev>
In-Reply-To: <391700.rc2008137171@nixpkgs.nixlore.dev>
References: <391700@nixpkgs.nixlore.dev> <391700.rc2008137171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391700#discussion_r2009047436
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
> @@ -1,49 +1,57 @@
> [...]
>  
> -  npmDepsHash = "sha256-V0NklVsPRqRJ479nIMWqs/sXciXOm6LAlIh3YcPPDEc=";
> +  npmDepsHash = "sha256-TIsVjdohsmvAAn9xQeeD5pu4CjXtYlD7bmKeDp113Lc=";
>  
>    npmBuildScript = "prepare";
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [ ];

Done.
