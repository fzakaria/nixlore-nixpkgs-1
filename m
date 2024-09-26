From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.reflex: 0.5.10 -> 0.6.0
Date: Thu, 26 Sep 2024 15:44:34 +0000
Message-ID: <344324.rc1777346636@nixpkgs.nixlore.dev>
In-Reply-To: <344324.rc1776868246@nixpkgs.nixlore.dev>
References: <344324@nixpkgs.nixlore.dev> <344324.rc1776868246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344324#discussion_r1777346636
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
> @@ -46,7 +46,7 @@
>  
>  buildPythonPackage rec {
>    pname = "reflex";
> -  version = "0.5.10";
> +  version = "0.6.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

thanks!
