From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.transformers: 4.50.3 -> 4.51.1
Date: Wed, 09 Apr 2025 08:40:45 +0000
Message-ID: <397089.rc2034803699@nixpkgs.nixlore.dev>
In-Reply-To: <397089.rc2034779899@nixpkgs.nixlore.dev>
References: <397089@nixpkgs.nixlore.dev> <397089.rc2034779899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397089#discussion_r2034803699
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
> @@ -134,6 +134,9 @@ buildPythonPackage rec {
>          flax
>          optax
>        ];
> +      hf_xet = [
> +        # hf-xet

It is not packaged. I have added comments to clarify.
