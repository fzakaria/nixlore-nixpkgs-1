From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeffects: fix bug 'missing spectrum analyzer'
Date: Sat, 28 Sep 2024 00:01:35 +0000
Message-ID: <344971.rc1779313951@nixpkgs.nixlore.dev>
In-Reply-To: <344971.rc1779312516@nixpkgs.nixlore.dev>
References: <344971@nixpkgs.nixlore.dev> <344971.rc1779312516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344971#discussion_r1779313951
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
> @@ -114,6 +114,11 @@ stdenv.mkDerivation rec {
>        )
>      '';
>  
> +  patches = [
> +    # Remove when lsp-plugins is >= 1.2.17. (https://github.com/wwmm/easyeffects/issues/3394)
> +    ./0001-Revert-Merge-pull-request-3340-from-violetmage-viole.patch

This is not an upstream patch and created by me, so I'm not sure where i would fetchpatch from.
