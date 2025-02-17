From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add ocamlPackages.nice_parser
Date: Mon, 17 Feb 2025 12:05:28 +0000
Message-ID: <382305.rc1958121297@nixpkgs.nixlore.dev>
In-Reply-To: <382305.patch.0c1bca2d442c@nixpkgs.nixlore.dev>
References: <382305@nixpkgs.nixlore.dev> <382305.patch.0c1bca2d442c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382305#discussion_r1958121297
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/nice_parser/default.nix b/pkgs/development/ocaml-modules/nice_parser/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  lib,
> +  buildDunePackage,
> +  fetchFromGitHub,
> +  menhir,
> +  ppx_jane,
> +  base,
> +  stdio,
> +  odoc,

```suggestion
  stdio,
```

The unused arguments can be removed, and some of the intermediate commits squashed into a single one.
