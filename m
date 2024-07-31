From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.aiohttp: 3.9.5 -> 3.10.0
Date: Wed, 31 Jul 2024 15:51:18 +0000
Message-ID: <331318.rc1698746714@nixpkgs.nixlore.dev>
In-Reply-To: <331318.rc1698678460@nixpkgs.nixlore.dev>
References: <331318@nixpkgs.nixlore.dev> <331318.rc1698678460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331318#discussion_r1698746714
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-fast-url-dispatcher/default.nix b/pkgs/development/python-modules/aiohttp-fast-url-dispatcher/default.nix
> @@ -30,6 +30,8 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [ poetry-core ];
>  
> +  pythonRelaxDeps = [ "aiohttp" ];

Sure, why not.
