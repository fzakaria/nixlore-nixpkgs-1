From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Wed, 24 Sep 2025 12:34:06 +0000
Message-ID: <423867.rc2375640768@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.23d92890e0d3@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.23d92890e0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2375640768
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  REDIS_URL = ""; # build error if not defined
> +  TAILWINDCSS_INSTALL_DIR = "${tailwindcss_3}/bin";
> +
> +  nativeBuildInputs = [
> +    nodejs
> +    npmHooks.npmConfigHook
> +    finalAttrs.dawarichGems
> +    finalAttrs.dawarichGems.wrappedRuby

double?
