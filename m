From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Thu, 09 May 2024 16:22:07 +0000
Message-ID: <308157.rc1595681378@nixpkgs.nixlore.dev>
In-Reply-To: <308157.rc1594795002@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev> <308157.rc1594795002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#discussion_r1595681378
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -29,6 +31,13 @@ buildPythonPackage rec {
>      export BERKELEYDB_DIR=${pkgs.db.dev};
>    '';
>  
> +    postPatch = ''
> +    substituteInPlace test3.py \

Is this good now ?
