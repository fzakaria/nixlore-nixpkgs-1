From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Sun, 08 Dec 2024 13:23:59 +0000
Message-ID: <342749.rc1874812452@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.4bb19284a54f@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.4bb19284a54f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1874812452
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
> @@ -2,33 +2,44 @@
> [...]
> -  version = "0.9.0";
> -  format = "setuptools";
> -  disabled = pythonOlder "3.7";
> +  version = "0.13.3";
> +
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";

same, you should remove it.
