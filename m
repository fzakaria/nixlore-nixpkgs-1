From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Wed, 15 Jan 2025 16:56:40 +0000
Message-ID: <373563.rc1917024782@nixpkgs.nixlore.dev>
In-Reply-To: <373563.rc1914763619@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.rc1914763619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1917024782
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-abi/default.nix b/pkgs/development/python-modules/eth-abi/default.nix
> @@ -8,56 +8,47 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "eth-abi";
> -  version = "4.1.0";
> -  format = "setuptools";
> -  disabled = pythonOlder "3.7";
> +  version = "5.1.0";

done
