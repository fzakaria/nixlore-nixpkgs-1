From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Sun, 12 May 2024 11:49:37 +0000
Message-ID: <308157.rc1597621117@nixpkgs.nixlore.dev>
In-Reply-To: <308157.rc1596465538@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev> <308157.rc1596465538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#discussion_r1597621117
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
> @@ -49,15 +22,13 @@ buildPythonPackage rec {
> [...]
>      })
>    ];
>  
> -  nativeBuildInputs = [
> -    installShellFiles
> -    setuptools
> -  ];
> +  nativeBuildInputs = [ installShellFiles setuptools ];

Done
