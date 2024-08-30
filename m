From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Fri, 30 Aug 2024 02:44:40 +0000
Message-ID: <338010.rc1737676736@nixpkgs.nixlore.dev>
In-Reply-To: <338010.rc1735595184@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.rc1735595184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1737676736
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -1,67 +1,58 @@
> [...]
> +      ert-runner
> +      f
> +      git
> +      noflet
> +      package-build
> +      s
> +      servant
> +      shell-split-string

None besides a slip.
