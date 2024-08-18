From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.p4-16-mode: fix build
Date: Sun, 18 Aug 2024 04:32:14 +0000
Message-ID: <335476.rc1720891256@nixpkgs.nixlore.dev>
In-Reply-To: <335476.patch.8f295e4d4221@nixpkgs.nixlore.dev>
References: <335476@nixpkgs.nixlore.dev> <335476.patch.8f295e4d4221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335476#discussion_r1720891256
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-packages.nix
> @@ -35,7 +35,23 @@ let
>  
>        super = imported;
>  
> -      overrides = { };
> +      overrides = {

Quite complex and tricky..
Future note: Should we dedup overrides between nongnu stable/devel?
