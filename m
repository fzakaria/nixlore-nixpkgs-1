From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.decoders: init at 1.0.0 with dependencies
Date: Thu, 22 May 2025 16:41:50 +0000
Message-ID: <409636.rc2102990654@nixpkgs.nixlore.dev>
In-Reply-To: <409636.patch.8ef3f194313e@nixpkgs.nixlore.dev>
References: <409636@nixpkgs.nixlore.dev> <409636.patch.8ef3f194313e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409636#discussion_r2102990654
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -226,6 +228,8 @@ let
>  
>          cmdliner_1_1 = callPackage ../development/ocaml-modules/cmdliner/1_1.nix { };
>  
> +        cbor = callPackage ../development/ocaml-modules/cbor { };
> +

Please keep this list alphabetically sorted.
