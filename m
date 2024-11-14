From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.postgresql: 5.0.0 -> 5.1.3
Date: Thu, 14 Nov 2024 19:37:10 +0000
Message-ID: <354230.rc1842793592@nixpkgs.nixlore.dev>
In-Reply-To: <354230.patch.0fffd481b7a1@nixpkgs.nixlore.dev>
References: <354230@nixpkgs.nixlore.dev> <354230.patch.0fffd481b7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354230#discussion_r1842793592
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/postgresql/default.nix b/pkgs/development/ocaml-modules/postgresql/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildDunePackage rec {
>    pname = "postgresql";
> -  version = "5.0.0";
> +  version = "5.1.0";
>  
>    useDune2 = true;

The release notes have this:

> Used new OCaml 4.12 C-macros.

The nix code has this:

```nix
  minimalOCamlVersion = "4.08";
```

I'm not sure whether that needs to be changed. Maybe someone knowing OCaml should have a look.
