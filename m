From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-io-dkms: 1.0.2 -> 1.0.4
Date: Mon, 21 Oct 2024 13:30:54 +0000
Message-ID: <349436.rc1808831702@nixpkgs.nixlore.dev>
In-Reply-To: <349436.patch.202cc3dad73d@nixpkgs.nixlore.dev>
References: <349436@nixpkgs.nixlore.dev> <349436.patch.202cc3dad73d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349436#discussion_r1808831702
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-io/default.nix b/pkgs/os-specific/linux/system76-io/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchFromGitHub, kernel }:
>  let
> -  version = "1.0.2";
> -  sha256 = "sha256-DWUjQmoojkzFv1p4Xyt0kOwwqQ216ocO5yR/ujhhMPA=";
> +  version = "1.0.4";
> +  sha256 = "sha256-VE6sCehjXlRuOVcK4EN2H+FhaVaBi/jrAYx4TZjbreA=";

```suggestion
  hash = "sha256-XXXXX";
```
Please use `hash` instead of `sha256` and regenerate the hash.
#325892
