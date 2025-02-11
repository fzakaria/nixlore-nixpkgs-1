From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] charmcraft: 3.2.2 -> 3.4.2
Date: Tue, 11 Feb 2025 20:51:01 +0000
Message-ID: <381233.rc1951583666@nixpkgs.nixlore.dev>
In-Reply-To: <381233.rc1951536166@nixpkgs.nixlore.dev>
References: <381233@nixpkgs.nixlore.dev> <381233.rc1951536166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381233#discussion_r1951583666
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-application/default.nix b/pkgs/development/python-modules/craft-application/default.nix
> @@ -30,7 +30,7 @@
>  
>  buildPythonPackage rec {
>    pname = "craft-application";
> -  version = "4.8.2";
> +  version = "4.9.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.10";

Removed :)
