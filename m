From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dnspython: modernize
Date: Wed, 09 Apr 2025 10:24:21 +0000
Message-ID: <397242.rc2035070795@nixpkgs.nixlore.dev>
In-Reply-To: <397242.rc2034526816@nixpkgs.nixlore.dev>
References: <397242@nixpkgs.nixlore.dev> <397242.rc2034526816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397242#discussion_r2035070795
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -13,48 +13,36 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "dnspython";
>    version = "2.7.0";
> -  format = "pyproject";
> -
> -  disabled = pythonOlder "3.9";

It's useless and might eventually have to be updated but will be forgotten.
