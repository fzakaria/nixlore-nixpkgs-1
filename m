From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.spyder: 5.5.3 -> 5.5.4
Date: Wed, 01 May 2024 14:23:29 +0000
Message-ID: <308103.rc1586352719@nixpkgs.nixlore.dev>
In-Reply-To: <308103.patch.780ac74e4a8a@nixpkgs.nixlore.dev>
References: <308103@nixpkgs.nixlore.dev> <308103.patch.780ac74e4a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308103#discussion_r1586352719
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
> @@ -41,14 +42,14 @@
>  
>  buildPythonPackage rec {
>    pname = "spyder";
> -  version = "5.5.3";
> -  format = "setuptools";
> +  version = "5.5.4";
> +  pyproject = true;

Who in the world propagates setuptools?🤔
Could you add `setuptools` to `build-system`?
