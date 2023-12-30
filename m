From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.eiswarnung: 1.2.0 -> 2.0.0
Date: Sat, 30 Dec 2023 11:24:20 +0000
Message-ID: <277267.rc1438564268@nixpkgs.nixlore.dev>
In-Reply-To: <277267.rc1437541009@nixpkgs.nixlore.dev>
References: <277267@nixpkgs.nixlore.dev> <277267.rc1437541009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277267#discussion_r1438564268
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eiswarnung/default.nix b/pkgs/development/python-modules/eiswarnung/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "eiswarnung";
> -  version = "1.2.0";
> +  version = "2.0.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.9";

Thanks
