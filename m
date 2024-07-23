From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.rect-mark: adopted by AndersonTorres
Date: Tue, 23 Jul 2024 00:11:15 +0000
Message-ID: <329248.rc1687266286@nixpkgs.nixlore.dev>
In-Reply-To: <329248.rc1687239666@nixpkgs.nixlore.dev>
References: <329248@nixpkgs.nixlore.dev> <329248.rc1687239666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329248#discussion_r1687266286
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix
> @@ -18,6 +19,8 @@ melpaBuild {
>      hash = "sha256-/8T1VTYkKUxlNWXuuS54S5jpl4UxJBbgSuWc17a/VyM=";
>    };
>  
> +  passthru.updateScript = unstableGitUpdater { };

This should be filled as a bug.
