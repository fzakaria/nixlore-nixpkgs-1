From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.quantile-forest: init at 1.3.4
Date: Thu, 28 Mar 2024 00:16:04 +0000
Message-ID: <298571.rc1542172698@nixpkgs.nixlore.dev>
In-Reply-To: <298571.patch.600500636510@nixpkgs.nixlore.dev>
References: <298571@nixpkgs.nixlore.dev> <298571.patch.600500636510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298571#discussion_r1542172698
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quantile-forest/default.nix b/pkgs/development/python-modules/quantile-forest/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    repo = "quantile-forest";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-hzLJq0y+qjc48PfHW3i73x9safGOy0V1HEQ5WR8IXpI=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    cython_3

Please add other dependencies explicitly.
https://github.com/zillow/quantile-forest/blob/a6583483fd880b6a9ee17ed750d07aba51d34247/pyproject.toml#L3-L10
