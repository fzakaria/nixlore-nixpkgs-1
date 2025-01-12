From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.8.3 -> 5.9.2 and fix
Date: Sun, 12 Jan 2025 05:20:11 +0000
Message-ID: <369307.rc1912370134@nixpkgs.nixlore.dev>
In-Reply-To: <369307.rc1899568414@nixpkgs.nixlore.dev>
References: <369307@nixpkgs.nixlore.dev> <369307.rc1899568414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369307#discussion_r1912370134
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -26,12 +26,10 @@ let
> [...]
>  python.pkgs.buildPythonApplication rec {
>    pname = "weblate";
> -  version = "5.8.3";
> +  version = "5.9.2";
>  
>    pyproject = true;
>  
> -  disabled = python.pythonOlder "3.11";

I think it is not necessary because we do not run it on different Python versions as it is an application.
