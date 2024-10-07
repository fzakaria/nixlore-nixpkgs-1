From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pynitrokey: 0.4.50 -> 0.6.0
Date: Mon, 07 Oct 2024 14:00:44 +0000
Message-ID: <346709.rc1790286726@nixpkgs.nixlore.dev>
In-Reply-To: <346709.patch.f4534b691ad4@nixpkgs.nixlore.dev>
References: <346709@nixpkgs.nixlore.dev> <346709.patch.f4534b691ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346709#discussion_r1790286726
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
> @@ -55,16 +55,16 @@ buildPythonPackage {
> [...]
>      nethsm
>      importlib-metadata
> +    nitrokey
> +    pyscard
> +    asn1crypto
>    ];
>  
>    nativeBuildInputs = [

`flit-core` should go to `build-system`.
