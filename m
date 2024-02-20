From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.ibis-framework: 7.1.0 -> 8.0.0
Date: Tue, 20 Feb 2024 01:02:36 +0000
Message-ID: <288207.rc1495126320@nixpkgs.nixlore.dev>
In-Reply-To: <288207.patch.14980426d44d@nixpkgs.nixlore.dev>
References: <288207@nixpkgs.nixlore.dev> <288207.patch.14980426d44d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288207#discussion_r1495126320
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -94,25 +96,24 @@ buildPythonPackage rec {
> [...]
> -  ]
> -  ++ pooch.optional-dependencies.progress
> -  ++ pooch.optional-dependencies.xxhash;
> +  ];
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> +    black

Can we remove tests that depend on black?
