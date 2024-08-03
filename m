From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add gnat14Packages
Date: Sat, 03 Aug 2024 11:49:54 +0000
Message-ID: <313763.rc1702720323@nixpkgs.nixlore.dev>
In-Reply-To: <313763.patch.7b1aed33b7af@nixpkgs.nixlore.dev>
References: <313763@nixpkgs.nixlore.dev> <313763.patch.7b1aed33b7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313763#discussion_r1702720323
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
> @@ -33,6 +44,16 @@ let
> [...]
>      };
> +    "14" = {
> +      src = fetchSpark2014 {
> +        rev = "ce5fad038790d5dc18f9b5345dc604f1ccf45b06";
> +        hash = "sha256-WprJJIe/GpcdabzR2xC2dAV7kIYdNTaTpNYoR3UYTVo=";
> +      };
> +      patches = [
> +        ./0001-fix-install.patch

Why is this patch necessary/what is it supposed to do?

Seems to me e.g. installing the gpr file would be kind of important.
