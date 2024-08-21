From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nyxt bundled dependencies
Date: Wed, 21 Aug 2024 08:53:08 +0000
Message-ID: <321845.rc1724689377@nixpkgs.nixlore.dev>
In-Reply-To: <321845.patch.bab6f05d1949@nixpkgs.nixlore.dev>
References: <321845@nixpkgs.nixlore.dev> <321845.patch.bab6f05d1949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321845#discussion_r1724689377
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
> @@ -1,56 +1,104 @@
> [...]
> +, wl-clipboard
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "nyxt";
> -  inherit (sbclPackages.nyxt) version;
> +  version = "3.11.7";

```suggestion
  version = "3.11.8";
```
