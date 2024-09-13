From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.radian: 0.6.12 -> 0.6.13
Date: Fri, 13 Sep 2024 06:17:50 +0000
Message-ID: <341405.rc1758244412@nixpkgs.nixlore.dev>
In-Reply-To: <341405.rc1758079576@nixpkgs.nixlore.dev>
References: <341405@nixpkgs.nixlore.dev> <341405.rc1758079576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341405#discussion_r1758244412
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
> @@ -19,7 +19,7 @@
>  
>  buildPythonPackage rec {
>    pname = "radian";
> -  version = "0.6.12";
> +  version = "0.6.13";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

Ah, I guess this is why?

https://github.com/NixOS/nixpkgs/issues/312288
