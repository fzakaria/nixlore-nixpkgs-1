From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.gsl:_1.24.3_=E2=86=92_1.25.0?=
Date: Wed, 06 Dec 2023 15:52:34 +0000
Message-ID: <272409.rc1417572508@nixpkgs.nixlore.dev>
In-Reply-To: <272409.patch.d458292440f8@nixpkgs.nixlore.dev>
References: <272409@nixpkgs.nixlore.dev> <272409.patch.d458292440f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272409#discussion_r1417572508
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/phylogenetics/default.nix b/pkgs/development/ocaml-modules/phylogenetics/default.nix
> @@ -14,6 +15,9 @@
>  , printbox-text
>  }:
>  
> +lib.throwIf (lib.versionAtLeast ocaml.version "5.0")

Not tested but I think 0.2 version works with ocaml 5 `https://github.com/biocaml/phylogenetics/releases/download/v0.2.0/phylogenetics-0.2.0.tbz`
cc @anmonteiro
