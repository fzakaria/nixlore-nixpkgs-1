From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: add updateScript's
Date: Mon, 22 Jul 2024 22:57:45 +0000
Message-ID: <329005.rc1687223941@nixpkgs.nixlore.dev>
In-Reply-To: <329005.r2192676293@nixpkgs.nixlore.dev>
References: <329005@nixpkgs.nixlore.dev> <329005.r2192676293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329005#discussion_r1687223941
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/default.nix
> @@ -20,6 +21,8 @@ melpaBuild rec {
>      prop-menu
>    ];
>  
> +  passthru.updateScript = unstableGitUpdater { };

Please test your change.  This fails to update.  The old version is a stable release 1.1.  You can use `gitUpdater` instead.
