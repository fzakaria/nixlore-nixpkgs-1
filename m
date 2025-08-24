From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Sun, 24 Aug 2025 22:57:12 +0000
Message-ID: <393512.rc2296842171@nixpkgs.nixlore.dev>
In-Reply-To: <393512.patch.e69459daa70f@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev> <393512.patch.e69459daa70f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2296842171
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -121,40 +124,12 @@ in
> [...]
> -    ];
> -  });
> -
> -  emacs29-macport = import ./make-emacs.nix (mkArgs {
> +  emacs30-macport = import ./make-emacs.nix (mkArgs {
>      pname = "emacs-mac";
> -    version = "29.1";
> +    version = "30.1.50";

@juuyokka I think latest version is now at "30.2.50". See https://github.com/jdtsmith/emacs-mac/commit/34f35407eb2d6d5f977ae671058eb17aa80dd58b
