From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.kdl: init
Date: Wed, 31 Jul 2024 11:33:27 +0000
Message-ID: <295211.rc1698357402@nixpkgs.nixlore.dev>
In-Reply-To: <295211.patch.bfd311ab665d@nixpkgs.nixlore.dev>
References: <295211@nixpkgs.nixlore.dev> <295211.patch.bfd311ab665d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295211#discussion_r1698357402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json2kdl/package.nix b/pkgs/by-name/js/json2kdl/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "ddef0dfe54db1dfbc96081b15ee6dd6ef2a807d3";
> +    hash = "sha256-zQCC5v2WmBAgso6IbLE2qgIzOdeUBxAElEvfYGjoC9M=";
> +  };
> +
> +  cargoHash = "sha256-jDdVSCtRp6heE72+bxF6ixaYNbJpKkCDg4mQskbQoZc=";
> +
> +  meta = {
> +    description = "A program that converts JSON files to KDL";

```suggestion
    description = "Program that converts JSON files to KDL";
```
