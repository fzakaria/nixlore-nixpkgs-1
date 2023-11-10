From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.tinygrad: init at 0.7.0
Date: Fri, 10 Nov 2023 10:10:37 +0000
Message-ID: <265216.rc1389198754@nixpkgs.nixlore.dev>
In-Reply-To: <265216.patch.6865c3bc5565@nixpkgs.nixlore.dev>
References: <265216@nixpkgs.nixlore.dev> <265216.patch.6865c3bc5565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265216#discussion_r1389198754
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    setuptools
> +    wheel
> +  ];
> +
> +  pythonImportsCheck = [ "tinygrad" ];
> +
> +  meta = with lib; {
> +    description = "You like pytorch? You like micrograd? You love tinygrad";

Although this is an upstream issue, I don't think it explains much.
IMO, the title of [this page](https://tinygrad.org/), `A simple and powerful neural network framework`, would be more appropriate.
