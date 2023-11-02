From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages:_small_fixes_for_OCaml_=E2=89=A5_?= =?utf-8?q?5.0?=
Date: Thu, 02 Nov 2023 14:01:42 +0000
Message-ID: <264307.rc1380193102@nixpkgs.nixlore.dev>
In-Reply-To: <264307.rc1380142682@nixpkgs.nixlore.dev>
References: <264307@nixpkgs.nixlore.dev> <264307.rc1380142682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264307#discussion_r1380193102
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dum/default.nix b/pkgs/development/ocaml-modules/dum/default.nix
> @@ -2,6 +2,10 @@
>  , easy-format
>  }:
>  
> +
> +lib.throwIf (lib.versionAtLeast ocaml.version "5.0")

Done. Thanks.
