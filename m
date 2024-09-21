From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tools: continue cleanup
Date: Sat, 21 Sep 2024 15:37:12 +0000
Message-ID: <343466.rc1769601573@nixpkgs.nixlore.dev>
In-Reply-To: <343466.rc1769601503@nixpkgs.nixlore.dev>
References: <343466@nixpkgs.nixlore.dev> <343466.rc1769601503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343466#discussion_r1769601573
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -44,23 +35,141 @@ let
> [...]
> +
> +    {
> +      imports =
> +        [ # Include the results of the hardware scan.
> +          ./hardware-configuration.nix
> +        ];
> +
> +    $bootLoaderConfig

I still kinda want to rewrite the whole thing tbh
