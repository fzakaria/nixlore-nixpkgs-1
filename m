From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.odate: 0.6 -> 0.7
Date: Mon, 26 Feb 2024 06:50:03 +0000
Message-ID: <291101.rc1502110328@nixpkgs.nixlore.dev>
In-Reply-To: <291101.patch.df9aa5836c02@nixpkgs.nixlore.dev>
References: <291101@nixpkgs.nixlore.dev> <291101.patch.df9aa5836c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291101#discussion_r1502110328
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/odate/default.nix b/pkgs/development/ocaml-modules/odate/default.nix
> @@ -4,20 +4,20 @@
> [...]
> -    sha256 = "1dk33lr0g2jnia2gqsm6nnc7nf256qgkm3v30w477gm6y2ppfm3h";
> +    sha256 = "sha256-C11HpftrYOCVyWT31wrqo8FVZuP7mRUkRv5IDeAZ+To=";
>    };
>  
>    nativeBuildInputs = [ menhir ];
>  
> -  # Ensure compatibility of v0.6 with menhir ≥ 20220210
> +  # Ensure compatibility of v0.7 with menhir ≥ 20220210

This change is super fishy.
