From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeffects: fix bug 'missing spectrum analyzer'
Date: Sat, 28 Sep 2024 00:14:11 +0000
Message-ID: <344971.rc1779317790@nixpkgs.nixlore.dev>
In-Reply-To: <344971.rc1779312516@nixpkgs.nixlore.dev>
References: <344971@nixpkgs.nixlore.dev> <344971.rc1779312516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344971#discussion_r1779317790
X-GitHub-Login: getchoo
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

Github doesn't provide a .patch equivalent for reverting commits; this should be fine
