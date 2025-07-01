From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{plotly,chart-studio}: fixes
Date: Tue, 01 Jul 2025 17:22:44 +0000
Message-ID: <421308.rc2178164391@nixpkgs.nixlore.dev>
In-Reply-To: <421308.rc2175662470@nixpkgs.nixlore.dev>
References: <421308@nixpkgs.nixlore.dev> <421308.rc2175662470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421308#discussion_r2178164391
X-GitHub-Login: sarahec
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

@Pandapip1 thank you for the quick review. It's greatly appreciated.
