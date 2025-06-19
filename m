From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semchunk: 3.2.1 -> 3.2.2
Date: Thu, 19 Jun 2025 01:33:46 +0000
Message-ID: <418006.rc2155839286@nixpkgs.nixlore.dev>
In-Reply-To: <418006.patch.60d3651e0f71@nixpkgs.nixlore.dev>
References: <418006@nixpkgs.nixlore.dev> <418006.patch.60d3651e0f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418006#discussion_r2155839286
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/semchunk/default.nix b/pkgs/development/python-modules/semchunk/default.nix
> @@ -9,12 +9,12 @@
>  
>  buildPythonPackage rec {
>    pname = "semchunk";
> -  version = "3.2.1";
> +  version = "3.2.2";
>    pyproject = true;
>  
>    src = fetchPypi {

`fetchFromGitHub` is preferred
