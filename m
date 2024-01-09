From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.rlax: fix build
Date: Tue, 09 Jan 2024 13:56:58 +0000
Message-ID: <275438.rc1446118363@nixpkgs.nixlore.dev>
In-Reply-To: <275438.rc1432022458@nixpkgs.nixlore.dev>
References: <275438@nixpkgs.nixlore.dev> <275438.rc1432022458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275438#discussion_r1446118363
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
> @@ -12,16 +12,16 @@
>  
>  buildPythonPackage rec {
>    pname = "mizani";
> -  version = "0.10.0";
> -  format = "pyproject";
> +  version = "0.9.3";

~~In the end it was not.
I was testing things around.~~
