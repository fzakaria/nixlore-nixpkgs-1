From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.wasm: 2.0.1 -> 2.0.2
Date: Fri, 06 Jun 2025 14:16:50 +0000
Message-ID: <413741.rc2132285955@nixpkgs.nixlore.dev>
In-Reply-To: <413741.rc2125632721@nixpkgs.nixlore.dev>
References: <413741@nixpkgs.nixlore.dev> <413741.rc2125632721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413741#discussion_r2132285955
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/wasm/default.nix b/pkgs/development/ocaml-modules/wasm/default.nix
> @@ -5,51 +5,58 @@
>    ocaml,
>    findlib,
>    ocamlbuild,
> +  menhir,
> +  dune_3,

Thanks for pointing it out. I cleaned up this derivation with `buildDunePackage`.
