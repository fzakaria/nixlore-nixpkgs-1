From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-ironicclient: 5.10.0 -> 5.10.1
Date: Fri, 11 Apr 2025 19:45:19 +0000
Message-ID: <397971.rc2040220006@nixpkgs.nixlore.dev>
In-Reply-To: <397971.patch.7653993cac22@nixpkgs.nixlore.dev>
References: <397971@nixpkgs.nixlore.dev> <397971.patch.7653993cac22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397971#discussion_r2040220006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ironicclient/default.nix b/pkgs/development/python-modules/python-ironicclient/default.nix
> @@ -25,12 +25,13 @@
> [...]
> -  version = "5.10.0";
> +  version = "5.10.1";
>    pyproject = true;
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-Eg2eakri5+1hPuKyq9+f4dL33il6G4LYLZvoWYfU4LY=";
> +  src = fetchgit {

pypi now has 5.10.1, too. Or we fetch from github. I don't really want to fetch from their crippled gitea.
