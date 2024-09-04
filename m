From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fyta-cli: 0.5.1 -> 0.6.6
Date: Wed, 04 Sep 2024 18:21:40 +0000
Message-ID: <335893.rc1744238181@nixpkgs.nixlore.dev>
In-Reply-To: <335893.rc1739979961@nixpkgs.nixlore.dev>
References: <335893@nixpkgs.nixlore.dev> <335893.rc1739979961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335893#discussion_r1744238181
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fyta-cli/default.nix b/pkgs/development/python-modules/fyta-cli/default.nix
> @@ -18,12 +19,15 @@ buildPythonPackage rec {
> [...]
> -  dependencies = [ aiohttp ];
> +  dependencies = [
> +    aiohttp
> +    mashumaro
> +  ];
>  
>    # Module has no tests
>    doCheck = false;

Looks like that I'm still missing a piece to get the tests running.
