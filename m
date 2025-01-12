From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] satysfi: 0.0.10 -> 0.0.11
Date: Sun, 12 Jan 2025 03:55:25 +0000
Message-ID: <372315.rc1912361994@nixpkgs.nixlore.dev>
In-Reply-To: <372315.patch.4e5f21d4eaad@nixpkgs.nixlore.dev>
References: <372315@nixpkgs.nixlore.dev> <372315.patch.4e5f21d4eaad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372315#discussion_r1912361994
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satysfi/package.nix b/pkgs/by-name/sa/satysfi/package.nix
> @@ -30,14 +30,18 @@ let
>      inherit (ocamlPackages.yojson) meta;
>    };
>  in
> -ocamlPackages.buildDunePackage rec {
> +let
> +  version = "0.0.11";

```suggestion
  ocamlPackages = ocaml-ng.ocamlPackages_4_14;

  version = "0.0.11";
```
add `ocaml-ng` to arguments
