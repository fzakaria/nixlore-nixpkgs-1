From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.optax: 0.2.2 -> 0.2.3
Date: Wed, 10 Jul 2024 05:57:51 +0000
Message-ID: <325867.rc1671661727@nixpkgs.nixlore.dev>
In-Reply-To: <325867.rc1671273479@nixpkgs.nixlore.dev>
References: <325867@nixpkgs.nixlore.dev> <325867.rc1671273479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325867#discussion_r1671661727
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/optax/default.nix b/pkgs/development/python-modules/optax/default.nix
> @@ -22,23 +30,26 @@ buildPythonPackage rec {
> [...]
>      "testsout"
>    ];
>  
> -  nativeBuildInputs = [ flit-core ];
> +  build-system = [ flit-core ];
>  
> -  buildInputs = [ jaxlib ];
> +  # buildInputs = [ jaxlib ];

It should have been removed. Now done.
