From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.gn-mode: init
Date: Mon, 16 Sep 2024 08:19:55 +0000
Message-ID: <342124.rc1760721344@nixpkgs.nixlore.dev>
In-Reply-To: <342124.rc1760382308@nixpkgs.nixlore.dev>
References: <342124@nixpkgs.nixlore.dev> <342124.rc1760382308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342124#discussion_r1760721344
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode/package.nix
> @@ -0,0 +1,18 @@
> [...]
> +  inherit (gn) src version;
> +
> +  files = ''("misc/emacs/gn-mode.el")'';
> +
> +  ignoreCompilationError = false;
> +
> +  meta = {
> +    inherit (gn.meta) homepage license maintainers;

> I do not think it is a good idea to add `gn` maintainers to `gn-mode` because it is possible that only some of them use Emacs and want to maintain `gn-mode`.
> 
> In addition, @rennsax, would you like to become a maintainer of `gn-mode`?

Oh, I'd like to. I use gn-mode for an essential project and I use Emacs almost every day. Shall I add my information in [maintainers/maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/979cdae832d37a2eb08c150b8188da1731e219f8/maintainers/maintainer-list.nix)?
