From: "gares" <gares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.elpi: use release tarball
Date: Fri, 20 Sep 2024 13:23:12 +0000
Message-ID: <343266.rc1768609463@nixpkgs.nixlore.dev>
In-Reply-To: <343266.rc1768603061@nixpkgs.nixlore.dev>
References: <343266@nixpkgs.nixlore.dev> <343266.rc1768603061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343266#discussion_r1768609463
X-GitHub-Login: gares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
> @@ -7,41 +8,41 @@
> [...]
> -    else if lib.versionAtLeast ocaml.version "4.07" then "1.15.2" else "1.14.1"
> +    else "1.15.2"
>  }:
>  
>  let p5 = camlp5; in
>  let camlp5 = p5.override { legacy = true; }; in
>  
> -let fetched = coqPackages.metaFetch ({

I use that feature via the coq nix toolbox.
But I also need elpi to have a version number (for conditional compilation).

I hope both requirements are not in conflict.
