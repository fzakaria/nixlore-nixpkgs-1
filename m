From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebuild-mode: 1.67 -> 1.70
Date: Wed, 17 Apr 2024 20:06:21 +0000
Message-ID: <300551.rc1569455669@nixpkgs.nixlore.dev>
In-Reply-To: <300551.patch.632d8c98f0ca@nixpkgs.nixlore.dev>
References: <300551@nixpkgs.nixlore.dev> <300551.patch.632d8c98f0ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300551#discussion_r1569455669
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix
> @@ -1,22 +1,28 @@
> [...]
>    pname = "ebuild-mode";
> -  version = "1.67";
> +  version = "1.70";
>  
> -  src = fetchurl {
> -    url = "https://dev.gentoo.org/~ulm/emacs/ebuild-mode-${version}.tar.xz";
> -    hash = "sha256-5qxHpu1BLtI8LFnL/sAoqmo80zeyElxIdFtAsfMefUE=";
> +  src = fetchgit {

We could do this with `fetchzip` to avoid a full clone: https://gitweb.gentoo.org/proj/ebuild-mode.git/snapshot/ebuild-mode-1.70.tar.bz2
