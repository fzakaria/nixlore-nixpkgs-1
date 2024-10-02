From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.augeas: init at 0.6
Date: Wed, 02 Oct 2024 19:23:25 +0000
Message-ID: <345943.rc1785117274@nixpkgs.nixlore.dev>
In-Reply-To: <345943.patch.964d4d949523@nixpkgs.nixlore.dev>
References: <345943@nixpkgs.nixlore.dev> <345943.patch.964d4d949523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345943#discussion_r1785117274
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/augeas/default.nix b/pkgs/development/ocaml-modules/augeas/default.nix
> @@ -0,0 +1,63 @@
> +{
> +  stdenv,
> +  fetchurl,
> +  fetchDebianPatch,
> +  autoreconfHook,
> +  makeWrapper,
> +  pkg-config,
> +  ocamlPackages,

Usually, packages from `ocamlPackages` do not receive it as argument: please take `ocaml` and `findlib` separately as arguments (instead of the full `ocamlPackages`).
