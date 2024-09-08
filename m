From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] python312Packages.notebook: 7.2.0 -> 7.2.2
Date: Sun, 08 Sep 2024 22:35:11 +0000
Message-ID: <340240.rc1749380607@nixpkgs.nixlore.dev>
In-Reply-To: <340240.patch.299c2dda2e25@nixpkgs.nixlore.dev>
References: <340240@nixpkgs.nixlore.dev> <340240.patch.299c2dda2e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340240#discussion_r1749380607
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
> @@ -17,28 +17,28 @@
> [...]
>    pname = "notebook";
> -  version = "7.2.0";
> -  disabled = pythonOlder "3.8";
> +  version = "7.2.2";
> +  pyproject = true;
>  
> -  format = "pyproject";
> +  disabled = pythonOlder "3.8";

Lately, I have gone with removing those useless `disabled = pythonOlder "3.<old_version>"`.
