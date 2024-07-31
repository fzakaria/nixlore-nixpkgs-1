From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.optimum: fix by relaxing dependency
Date: Wed, 31 Jul 2024 06:01:03 +0000
Message-ID: <331084.rc1697943398@nixpkgs.nixlore.dev>
In-Reply-To: <331084.rc1697831109@nixpkgs.nixlore.dev>
References: <331084@nixpkgs.nixlore.dev> <331084.rc1697831109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331084#discussion_r1697943398
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/optimum/default.nix b/pkgs/development/python-modules/optimum/default.nix
> @@ -39,6 +45,10 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools ];
>  
> +  pythonRelaxDeps = [
> +    "transformers"
> +  ];

I forgot to run the formatter after my change.
Good catch !
