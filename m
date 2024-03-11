From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.shapely: 2.0.2 -> 2.0.3
Date: Mon, 11 Mar 2024 06:58:50 +0000
Message-ID: <293237.rc1519228409@nixpkgs.nixlore.dev>
In-Reply-To: <293237.rc1518735654@nixpkgs.nixlore.dev>
References: <293237@nixpkgs.nixlore.dev> <293237.rc1518735654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293237#discussion_r1519228409
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
> @@ -1,27 +1,28 @@
> [...]
> -, pytestCheckHook
>  }:
>  
>  buildPythonPackage rec {
>    pname = "shapely";
> -  version = "2.0.2";
> +  version = "2.0.3";
>    format = "pyproject";

Thank you, good point, applied in 391634c3434fd98f708b78a9339efc6149366e86 .
