From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.hsc3-mode: trivialBuild -> melpaBuild
Date: Sat, 20 Jul 2024 03:29:17 +0000
Message-ID: <328579.rc1685232695@nixpkgs.nixlore.dev>
In-Reply-To: <328579.patch.78b169669644@nixpkgs.nixlore.dev>
References: <328579@nixpkgs.nixlore.dev> <328579.patch.78b169669644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328579#discussion_r1685232695
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3/default.nix
> @@ -1,21 +1,23 @@
> [...]
> -  };
> +  files = ''("emacs/*.el")'';
>  
>    packageRequires = [ haskell-mode ];
>  
> -  sourceRoot = "hsc3-${version}/emacs";
> -
>    meta = {

Would you like to become its maintainer @nagy?
