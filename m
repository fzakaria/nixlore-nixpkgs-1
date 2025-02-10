From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: small fixes for GCC 14
Date: Mon, 10 Feb 2025 06:49:34 +0000
Message-ID: <380824.rc1948479281@nixpkgs.nixlore.dev>
In-Reply-To: <380824.patch.46370dd47a04@nixpkgs.nixlore.dev>
References: <380824@nixpkgs.nixlore.dev> <380824.patch.46370dd47a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380824#discussion_r1948479281
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.16.nix b/pkgs/development/ocaml-modules/janestreet/0.16.nix
> @@ -191,6 +191,10 @@ with self;
>      version = "0.16.1";
>      pname = "async_ssl";
>      hash = "sha256-83YKxvVb/JwBnQG4R/R1Ztik9T/hO4cbiNTfFnErpG4=";
> +    patches = fetchpatch {
> +      url = "https://raw.githubusercontent.com/ocaml/opam-source-archives/main/patches/async_ssl/no-incompatible-pointer-types-0161.patch";

```suggestion
      url = "https://github.com/ocaml/opam-source-archives/raw/d7f046579bfc7cfe77ce12f57fd11c206e7e9f30/patches/async_ssl/no-incompatible-pointer-types-0161.patch";
```
