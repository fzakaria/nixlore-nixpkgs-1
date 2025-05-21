From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.vdom:_0.2_=E2=86=92_0.3_(renamed_?= =?utf-8?q?from_ocaml-vdom)?=
Date: Wed, 21 May 2025 11:47:33 +0000
Message-ID: <408850.rc2100075518@nixpkgs.nixlore.dev>
In-Reply-To: <408850.rc2097310451@nixpkgs.nixlore.dev>
References: <408850@nixpkgs.nixlore.dev> <408850.rc2097310451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408850#discussion_r2100075518
X-GitHub-Login: vbgl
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

My intent was to document when the change took place in `nixpkgs`, but it is fine as it is now. Thanks for your contribution.
