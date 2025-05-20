From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.vdom:_0.2_=E2=86=92_0.3_(renamed_?= =?utf-8?q?from_ocaml-vdom)?=
Date: Tue, 20 May 2025 17:37:16 +0000
Message-ID: <408850.rc2098528795@nixpkgs.nixlore.dev>
In-Reply-To: <408850.rc2097310451@nixpkgs.nixlore.dev>
References: <408850@nixpkgs.nixlore.dev> <408850.rc2097310451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408850#discussion_r2098528795
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1467,7 +1467,7 @@ let
>  
>          ocaml-version = callPackage ../development/ocaml-modules/ocaml-version { };
>  
> -        ocaml-vdom = callPackage ../development/ocaml-modules/ocaml-vdom { };
> +        ocaml-vdom = throw "ocamlPackages.ocaml-vdom was renamed to ocamlPackages.vdom";

I am unsure if you mean today’s date or date it was renamed… I did its rename.
