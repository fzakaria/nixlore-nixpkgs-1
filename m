From: "Net-Mist" <Net-Mist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rope: 1.9.0 -> 1.12.0
Date: Wed, 28 Feb 2024 21:16:59 +0000
Message-ID: <291884.rc1506675784@nixpkgs.nixlore.dev>
In-Reply-To: <291884.rc1505201991@nixpkgs.nixlore.dev>
References: <291884@nixpkgs.nixlore.dev> <291884.rc1505201991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291884#discussion_r1506675784
X-GitHub-Login: Net-Mist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rope/default.nix b/pkgs/development/python-modules/rope/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "rope";
> -  version = "1.9.0";
> +  version = "1.12.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

done. Thanks for the suggestion
