From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 21:38:42 +0000
Message-ID: <392471.rc2010961823@nixpkgs.nixlore.dev>
In-Reply-To: <392471.patch.db2eef5af63a@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.patch.db2eef5af63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2010961823
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
> @@ -19,12 +19,27 @@ let
> [...]
>    initialPackages = self: { };
>  
> -  plugins = callPackage ./generated.nix {
> +  cocPlugins = callPackage ./cocPlugins.nix {
>      inherit buildVimPlugin;
> +  };
> +
> +  luaPackagePugins = callPackage ./luaPackagePlugins.nix {

Plugins not Pugins :)
