From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlformat-mlx: init at 0.26.2.0
Date: Thu, 26 Dec 2024 10:09:08 +0000
Message-ID: <367235.rc1897815935@nixpkgs.nixlore.dev>
In-Reply-To: <367235.rc1897815375@nixpkgs.nixlore.dev>
References: <367235@nixpkgs.nixlore.dev> <367235.rc1897815375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367235#discussion_r1897815935
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  cmdliner,
> +  odoc,
> +  ocamlformat-mlx-lib,
> +  re,
> +}:
> +buildDunePackage rec {
> +  pname = "ocamlformat-mlx";
> +  version = "0.26.2.0";

Not sure if minimalOcamlVersion is inheritable as well
