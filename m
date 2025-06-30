From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{plotly,chart-studio}: fixes
Date: Mon, 30 Jun 2025 18:33:48 +0000
Message-ID: <421308.rc2175662470@nixpkgs.nixlore.dev>
In-Reply-To: <421308.patch.7d913af5abb6@nixpkgs.nixlore.dev>
References: <421308@nixpkgs.nixlore.dev> <421308.patch.7d913af5abb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421308#discussion_r2175662470
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
> @@ -34,18 +34,21 @@
>    statsmodels,
>    which,
>    xarray,
> +
> +  # update script
> +  gitUpdater,

Nit: I strongly prefer `nix-update-script`
