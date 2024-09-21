From: "kinzokudev" <kinzokudev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlq: init at 0.1.6
Date: Sat, 21 Sep 2024 13:53:37 +0000
Message-ID: <340634.rc1769565593@nixpkgs.nixlore.dev>
In-Reply-To: <340634.rc1749934292@nixpkgs.nixlore.dev>
References: <340634@nixpkgs.nixlore.dev> <340634.rc1749934292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340634#discussion_r1769565593
X-GitHub-Login: kinzokudev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlq/package.nix b/pkgs/by-name/to/tomlq/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-g8xjz8qCTiulTwcEbLTHYldw4PI+4ZfCOMJs+J6L1C4=";
> +  };
> +
> +  cargoHash = "sha256-/cepTVJoBM1LYZkFpH9UCvE74cSszHDaeThsZksQ1P8=";
> +
> +  meta = with lib; {
> +    description = "A tool for getting data from TOML files on the command line";
> +    homepage = "https://github.com/cryptaliagy/tomlq";

> `changelog = "https://github.com/cryptaliagy/tomlq/releases/tag/${version}";`

So I just add this in the `meta` attrset?
