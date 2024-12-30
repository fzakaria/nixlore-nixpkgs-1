From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.8.3 -> 5.9.2 and fix
Date: Mon, 30 Dec 2024 14:08:42 +0000
Message-ID: <369307.rc1899568414@nixpkgs.nixlore.dev>
In-Reply-To: <369307.patch.361ddcd4401f@nixpkgs.nixlore.dev>
References: <369307@nixpkgs.nixlore.dev> <369307.patch.361ddcd4401f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369307#discussion_r1899568414
X-GitHub-Login: erictapen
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

Why remove this? Upstream says the same thing https://github.com/WeblateOrg/weblate/blob/main/pyproject.toml#L167C1-L167C27
