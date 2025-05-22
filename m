From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.decoders: init at 1.0.0 with dependencies
Date: Thu, 22 May 2025 17:19:17 +0000
Message-ID: <409636.rc2103054063@nixpkgs.nixlore.dev>
In-Reply-To: <409636.rc2102990654@nixpkgs.nixlore.dev>
References: <409636@nixpkgs.nixlore.dev> <409636.rc2102990654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409636#discussion_r2103054063
X-GitHub-Login: Infinidoge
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

I thought I put it in the right place but I think it got unsorted after a rebase, fixing now

(Edit: I actually just put it in the wrong place, whoops)
