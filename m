From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gower: init at 0.1.2
Date: Mon, 18 Nov 2024 14:03:56 +0000
Message-ID: <350747.rc1846646363@nixpkgs.nixlore.dev>
In-Reply-To: <350747.rc1824639269@nixpkgs.nixlore.dev>
References: <350747@nixpkgs.nixlore.dev> <350747.rc1824639269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350747#discussion_r1846646363
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gower/default.nix b/pkgs/development/python-modules/gower/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonImportsCheck = [ "gower" ];
> +
> +  dependencies = [
> +    setuptools
> +    scipy
> +    pandas
> +  ];
> +

Can we fetch the source from GitHub?
I guess the PyPI tarball has no test code.
