From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.arviz: 0.17.0 -> 0.17.1
Date: Fri, 15 Mar 2024 10:04:26 +0000
Message-ID: <295744.rc1526040136@nixpkgs.nixlore.dev>
In-Reply-To: <295744.rc1524092198@nixpkgs.nixlore.dev>
References: <295744@nixpkgs.nixlore.dev> <295744.rc1524092198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295744#discussion_r1526040136
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
> @@ -31,7 +31,7 @@
>  
>  buildPythonPackage rec {
>    pname = "arviz";
> -  version = "0.17.0";
> +  version = "0.17.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

Hmm, it seems that the python minimal version is 3.9 for this release:
https://github.com/arviz-devs/arviz/blob/60bbdff87018b907d492d9e228b0d9e67b8a5a2a/setup.py#L61
