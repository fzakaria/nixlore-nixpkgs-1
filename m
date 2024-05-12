From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npins: 0.2.2 -> 0.2.4
Date: Sun, 12 May 2024 16:38:51 +0000
Message-ID: <311030.rc1597673110@nixpkgs.nixlore.dev>
In-Reply-To: <311030.patch.8066db1e3c67@nixpkgs.nixlore.dev>
References: <311030@nixpkgs.nixlore.dev> <311030.patch.8066db1e3c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311030#discussion_r1597673110
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/npins/default.nix b/pkgs/tools/nix/npins/default.nix
> @@ -19,7 +19,7 @@ in rustPlatform.buildRustPackage rec {
>    version = src.version;
>    src = passthru.mkSource sources.npins;
>  
> -  cargoSha256 = "sha256-eySVpmCVWBJfyAkTQv+LqojWMO/3r6kBYP1a4z+FYHY=";
> +  cargoSha256 = "sha256-YwMypBl+P1ygf4zUbkZlq4zPrOzf+lPOz2FLg2/xI3k=";

```suggestion
  cargoHash = "sha256-YwMypBl+P1ygf4zUbkZlq4zPrOzf+lPOz2FLg2/xI3k=";
```
