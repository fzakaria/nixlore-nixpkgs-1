From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Mon, 02 Sep 2024 02:57:26 +0000
Message-ID: <338010.rc1740275762@nixpkgs.nixlore.dev>
In-Reply-To: <338010.rc1739645933@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.rc1739645933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1740275762
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -38,30 +56,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    runHook preBuild
> +  ];
>  
> -    emacs --batch -L . -f batch-byte-compile cask.el cask-cli.el
> -
> -    runHook postBuild
> -  '';
> +  doCheck = true;

I will delete this, then.
