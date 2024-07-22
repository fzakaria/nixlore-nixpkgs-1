From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: add updateScript's
Date: Mon, 22 Jul 2024 23:01:10 +0000
Message-ID: <329005.rc1687225747@nixpkgs.nixlore.dev>
In-Reply-To: <329005.r2192676293@nixpkgs.nixlore.dev>
References: <329005@nixpkgs.nixlore.dev> <329005.r2192676293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329005#discussion_r1687225747
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix
> @@ -15,6 +16,8 @@ melpaBuild {
>      hash = "sha256-cVkK9EF6qQyVV3uVqnBEjF8e9nEx/8ixnM8PvxqCyYE=";
>    };
>  
> +    passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };

wrong indentation
