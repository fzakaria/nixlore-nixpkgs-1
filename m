From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] doc: autogenerate python interpreter table
Date: Thu, 23 May 2024 09:29:15 +0000
Message-ID: <313408.rc1611344661@nixpkgs.nixlore.dev>
In-Reply-To: <313408.patch.b66fe776ccaa@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev> <313408.patch.b66fe776ccaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408#discussion_r1611344661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/python-interpreter-table.nix b/doc/doc-support/python-interpreter-table.nix
> @@ -0,0 +1,63 @@
> +# For debugging, run in this directory:
> +#     nix eval --impure --raw --expr 'import ./python-interpreter-table.nix {}'
> +{ pkgs ? (import ../.. { config = { }; overlays = []; }) }:
> +let
> +  lib = pkgs.lib;

```suggestion
{ pkgs ? (import ../.. { config = { }; overlays = []; }), lib ? pkgs.lib }:
let
```
