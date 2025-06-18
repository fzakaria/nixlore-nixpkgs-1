From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.fireworks-ai: 0.15.13 -> 0.17.16
Date: Wed, 18 Jun 2025 23:20:58 +0000
Message-ID: <416762.rc2155708572@nixpkgs.nixlore.dev>
In-Reply-To: <416762.rc2147400006@nixpkgs.nixlore.dev>
References: <416762@nixpkgs.nixlore.dev> <416762.rc2147400006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416762#discussion_r2155708572
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
> @@ -25,29 +36,98 @@
>    tqdm,
>  }:
>  
> +let
> +  asyncstdlib-fw = buildPythonPackage rec {

@natsukium please re-review, thanks.
