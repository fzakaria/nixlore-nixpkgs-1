From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.responses: 0.23.3 -> 0.24.0
Date: Sun, 19 Nov 2023 19:20:25 +0000
Message-ID: <265338.rc1398479258@nixpkgs.nixlore.dev>
In-Reply-To: <265338.rc1382321229@nixpkgs.nixlore.dev>
References: <265338@nixpkgs.nixlore.dev> <265338.rc1382321229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265338#discussion_r1398479258
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/responses/default.nix b/pkgs/development/python-modules/responses/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "responses";
> -  version = "0.23.3";
> +  version = "0.24.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

Thanks
