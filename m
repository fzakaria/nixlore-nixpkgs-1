From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.janeStreet_0_9_0: drop
Date: Mon, 22 Apr 2024 05:24:41 +0000
Message-ID: <305886.rc1574141611@nixpkgs.nixlore.dev>
In-Reply-To: <305886.patch.82864d1bfd30@nixpkgs.nixlore.dev>
References: <305886@nixpkgs.nixlore.dev> <305886.patch.82864d1bfd30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305886#discussion_r1574141611
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -830,16 +830,6 @@ let
>        ppx_bap = callPackage ../development/ocaml-modules/ppx_bap { };
>      })).overrideScope liftJaneStreet;
>  
> -    janeStreet_0_9_0 = import ../development/ocaml-modules/janestreet/old.nix {

Please also remove that fie.
