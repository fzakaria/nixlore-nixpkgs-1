From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mini-treewide: use melpabuild in some Elisp packages
Date: Wed, 17 Jul 2024 14:02:22 +0000
Message-ID: <325168.rc1681115971@nixpkgs.nixlore.dev>
In-Reply-To: <325168.patch.92b5736994c4@nixpkgs.nixlore.dev>
References: <325168@nixpkgs.nixlore.dev> <325168.patch.92b5736994c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325168#discussion_r1681115971
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix
> @@ -1,55 +1,34 @@
> [...]
> -, writeScript
> +{
> +  lib,
> +  acm,
> +  fetchFromGitHub,
> +  melpaBuild,
> +  popon,
> +  unstableGitUpdater,

Just a nit, but for the packages I maintain I prefer to keep these in the same order they're used rather than alphabetical order (with lib & stdenv as an exception).
