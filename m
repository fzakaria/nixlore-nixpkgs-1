From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.bleach: 6.0.0 -> 6.1.0
Date: Sun, 19 Nov 2023 21:56:55 +0000
Message-ID: <264856.rc1398502168@nixpkgs.nixlore.dev>
In-Reply-To: <264856.rc1379975734@nixpkgs.nixlore.dev>
References: <264856@nixpkgs.nixlore.dev> <264856.rc1379975734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264856#discussion_r1398502168
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bleach/default.nix b/pkgs/development/python-modules/bleach/default.nix
> @@ -13,12 +13,12 @@
>  
>  buildPythonPackage rec {
>    pname = "bleach";
> -  version = "6.0.0";
> +  version = "6.1.0";
>    disabled = pythonOlder "3.7";

Fixed, thanks.
