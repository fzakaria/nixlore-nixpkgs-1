From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.fiber: unstable-2023-02-28 -> 3.7.0
Date: Fri, 17 Nov 2023 15:32:16 +0000
Message-ID: <268060.rc1397501739@nixpkgs.nixlore.dev>
In-Reply-To: <268060.patch.64fbf797dd4d@nixpkgs.nixlore.dev>
References: <268060@nixpkgs.nixlore.dev> <268060.patch.64fbf797dd4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268060#discussion_r1397501739
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/fiber/default.nix b/pkgs/development/ocaml-modules/fiber/default.nix
> @@ -1,20 +1,22 @@
> [...]
> -    rev = "5563b588c1313f128eafa74d66f0626c9128d34d";
> -    hash = "sha256-18GfGXpu+uiIiCuLhIx5z5jRkem1nNWaQB6Ms0AE9sE=";
> +  src = fetchurl {
> +    url = "https://github.com/ocaml-dune/fiber/releases/download/${version}/fiber-lwt-${version}.tbz";
> +    hash = "sha256-hkihWuk/5pQpmc42iHQpo5E7YoKcRxTlIMwOehw7loI=";
>    };
>  
>    duneVersion = "3";

This line is no longer needed and may be removed.
