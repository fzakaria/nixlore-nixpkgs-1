From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.cow: 2.4.0 -> 2.5.0
Date: Tue, 10 Jun 2025 08:06:27 +0000
Message-ID: <414675.rc2137201876@nixpkgs.nixlore.dev>
In-Reply-To: <414675.rc2136913803@nixpkgs.nixlore.dev>
References: <414675@nixpkgs.nixlore.dev> <414675.rc2136913803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414675#discussion_r2137201876
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cow/default.nix b/pkgs/development/ocaml-modules/cow/default.nix
> @@ -10,15 +10,14 @@
> [...]
> -  duneVersion = "3";
> -  minimalOCamlVersion = "4.08";
> -
> -  version = "2.4.0";
> +  version = "2.5.0";
>    pname = "cow";
>  
> +  minimalOCamlVersion = "4.03";

Is that so? I thought the derivation of the OCaml package needed the minimal OCaml version to prevent failure when building with an old OCaml compiler. In fact, the opam file of ocaml-cow sets constraints for OCaml.
ref: https://github.com/mirage/ocaml-cow/blob/3f53db99b048261b774e45d22d57c7c71f02092b/cow.opam#L18
