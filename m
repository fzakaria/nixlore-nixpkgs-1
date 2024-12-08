From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Sun, 08 Dec 2024 13:23:25 +0000
Message-ID: <342749.rc1874811104@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.9732cd60162a@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.9732cd60162a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1874811104
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-abi/default.nix b/pkgs/development/python-modules/eth-abi/default.nix
> @@ -2,62 +2,58 @@
> [...]
> -  version = "4.1.0";
> -  format = "setuptools";
> -  disabled = pythonOlder "3.7";
> +  version = "5.1.0";
> +
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";

Feel free to drop this, it is quite useless.
