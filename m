From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.jsonfly-nvim: 2024-09-30 -> 2025-06-07
Date: Fri, 13 Jun 2025 11:45:17 +0000
Message-ID: <415792.rc2144923748@nixpkgs.nixlore.dev>
In-Reply-To: <415792.patch.d8f928befe38@nixpkgs.nixlore.dev>
References: <415792@nixpkgs.nixlore.dev> <415792.patch.d8f928befe38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415792#discussion_r2144923748
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/jsonfly-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/jsonfly-nvim/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "db4394d856059d99d82ea2c75d033721e9dcb1fc";
> +    hash = "sha256-PmYm+vZ0XONoHUo08haBozbXRpN+/LAlr6Fyg7anTNw=";
> +  };
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "❴🦋❵ Fly through your JSON / XML / YAML files with ease. Search ✨ blazingly fast ✨ for keys via Telescope.";

Please, get rid of emojis in the package descriptions.
Also, remove the final period (https://nixos.org/manual/nixpkgs/unstable/#var-meta-description).
