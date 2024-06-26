From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.flax: 0.8.4 -> 0.8.5
Date: Wed, 26 Jun 2024 19:34:35 +0000
Message-ID: <322609.rc1655421154@nixpkgs.nixlore.dev>
In-Reply-To: <322609.patch.620cfcbbee06@nixpkgs.nixlore.dev>
References: <322609@nixpkgs.nixlore.dev> <322609.patch.620cfcbbee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322609#discussion_r1655421154
X-GitHub-Login: samuela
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

nit: in the interest of keeping commits as small as possible, i'd prefer putting this in a different commit/pr but it's not a big deal
