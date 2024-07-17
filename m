From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mini-treewide: use melpabuild in some Elisp packages
Date: Wed, 17 Jul 2024 09:55:25 +0000
Message-ID: <325168.rc1680774467@nixpkgs.nixlore.dev>
In-Reply-To: <325168.patch.a12ddd7ffcc7@nixpkgs.nixlore.dev>
References: <325168@nixpkgs.nixlore.dev> <325168.patch.a12ddd7ffcc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325168#discussion_r1680774467
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
> @@ -1,12 +1,12 @@
> [...]
> +  evil,
> +  fetchFromGitHub,
> +  markdown-mode,
> +  melpaBuild,
>  }:
>  
> -trivialBuild rec {
> +melpaBuild rec {

nit
```suggestion
melpaBuild {
```
