From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.flax: 0.8.4 -> 0.8.5
Date: Wed, 26 Jun 2024 19:53:11 +0000
Message-ID: <322609.rc1655439050@nixpkgs.nixlore.dev>
In-Reply-To: <322609.rc1655421154@nixpkgs.nixlore.dev>
References: <322609@nixpkgs.nixlore.dev> <322609.rc1655421154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322609#discussion_r1655439050
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
> @@ -1,32 +1,40 @@
> [...]
> +  einops,
> +  keras,
> +  pytest-xdist,
> +  pytestCheckHook,
> +  tensorflow,
> +
> +  # optional-dependencies
> +  matplotlib,

Ok, I'll think about it for future PRs !
