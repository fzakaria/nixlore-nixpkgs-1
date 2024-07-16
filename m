From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 2.1.5 -> 2.2.0
Date: Tue, 16 Jul 2024 09:08:29 +0000
Message-ID: <324381.rc1679036211@nixpkgs.nixlore.dev>
In-Reply-To: <324381.patch.3f6b0d69560a@nixpkgs.nixlore.dev>
References: <324381@nixpkgs.nixlore.dev> <324381.patch.3f6b0d69560a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324381#discussion_r1679036211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
> @@ -2,82 +2,18 @@
>    ocaml, unzip, ncurses, curl, bubblewrap, Foundation
>  }:
>  
> -assert lib.versionAtLeast ocaml.version "4.02.3";
> +assert lib.versionAtLeast ocaml.version "4.08.0";
>  
>  let
>    srcs = {

We might as well remove now the entire let in
