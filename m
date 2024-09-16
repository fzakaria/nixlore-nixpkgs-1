From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.gn-mode: init
Date: Mon, 16 Sep 2024 00:38:39 +0000
Message-ID: <342124.rc1760418937@nixpkgs.nixlore.dev>
In-Reply-To: <342124.patch.93424a6ca57b@nixpkgs.nixlore.dev>
References: <342124@nixpkgs.nixlore.dev> <342124.patch.93424a6ca57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342124#discussion_r1760418937
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode-from-sources/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode-from-sources/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  gn,
> +  melpaBuild,
> +}:
> +
> +melpaBuild {
> +  pname = "gn-mode-from-sources";

If `pname` is not `gn-mode`, then it is necessary to set `ename = "gn-mode";` to successfully build this package.
