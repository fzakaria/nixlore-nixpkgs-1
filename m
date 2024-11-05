From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.org-xlatex: mark as broken without xwidgets
Date: Tue, 05 Nov 2024 17:13:18 +0000
Message-ID: <353758.rc1829730954@nixpkgs.nixlore.dev>
In-Reply-To: <353758.patch.408bb50eb1f0@nixpkgs.nixlore.dev>
References: <353758@nixpkgs.nixlore.dev> <353758.patch.408bb50eb1f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353758#discussion_r1829730954
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -1381,6 +1381,13 @@ let
>          # TODO report to upstream
>          org-kindle = addPackageRequires super.org-kindle [ self.dash ];
>  
> +        # Requires xwidgets compiled into emacs, so mark this package
> +        # as broken if emacs hasn't been compiled with the flag.
> +        org-xlatex =

I am aware that attributes in this file are not sorted.  However, the tail of them is indeed sorted.  Could you move org-xlatex to the right place?  I am also willing to do it for you.
