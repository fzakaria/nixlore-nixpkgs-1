From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Wed, 13 Nov 2024 00:57:25 +0000
Message-ID: <355506.rc1839106896@nixpkgs.nixlore.dev>
In-Reply-To: <355506.patch.8cd90aba7cf9@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.patch.8cd90aba7cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1839106896
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rectpack/default.nix b/pkgs/development/python-modules/rectpack/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  # tests are base on nose
> +  pythonImportsCheck = [ "rectpack" ];
> +
> +  meta = with lib; {
> +    description = "A collection of algorithms for solving the 2D knapsack problem";

```suggestion
    description = "Collection of algorithms for solving the 2D knapsack problem";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
