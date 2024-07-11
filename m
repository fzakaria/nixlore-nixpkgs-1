From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.devito: 4.8.8 -> 4.8.9
Date: Thu, 11 Jul 2024 09:26:03 +0000
Message-ID: <326125.rc1673704881@nixpkgs.nixlore.dev>
In-Reply-To: <326125.patch.7d17f0614ffe@nixpkgs.nixlore.dev>
References: <326125@nixpkgs.nixlore.dev> <326125.patch.7d17f0614ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326125#discussion_r1673704881
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -25,7 +25,7 @@
>  
>  buildPythonPackage rec {
>    pname = "devito";
> -  version = "4.8.8";
> +  version = "4.8.9";
>    format = "setuptools";

Could you add `pyproject = true` and `build-system = [ setuptools ]`?
