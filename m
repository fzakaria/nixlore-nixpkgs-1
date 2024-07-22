From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.rect-mark: adopted by AndersonTorres
Date: Mon, 22 Jul 2024 23:26:15 +0000
Message-ID: <329248.rc1687239666@nixpkgs.nixlore.dev>
In-Reply-To: <329248.patch.2923c0c14a33@nixpkgs.nixlore.dev>
References: <329248@nixpkgs.nixlore.dev> <329248.patch.2923c0c14a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329248#discussion_r1687239666
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix
> @@ -18,6 +19,8 @@ melpaBuild {
>      hash = "sha256-/8T1VTYkKUxlNWXuuS54S5jpl4UxJBbgSuWc17a/VyM=";
>    };
>  
> +  passthru.updateScript = unstableGitUpdater { };

does not work for stable versions
