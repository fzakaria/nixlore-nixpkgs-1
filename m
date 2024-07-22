From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: add updateScript's
Date: Mon, 22 Jul 2024 22:39:24 +0000
Message-ID: <329005.rc1687211565@nixpkgs.nixlore.dev>
In-Reply-To: <329005@nixpkgs.nixlore.dev>
References: <329005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329005#discussion_r1687211565
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -69,7 +69,9 @@ in
>  
>    mu4e = callPackage ./manual-packages/mu4e { };
>  
> -  notdeft = callPackage ./manual-packages/notdeft { };
> +  notdeft = callPackage ./manual-packages/notdeft {
> +    inherit (pkgs) pkg-config tclap xapian;
> +  };

https://github.com/NixOS/nixpkgs/pull/329005#discussion_r1685882528
