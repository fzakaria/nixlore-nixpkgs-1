From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.gn-mode: init
Date: Mon, 16 Sep 2024 08:29:39 +0000
Message-ID: <342124.rc1760734944@nixpkgs.nixlore.dev>
In-Reply-To: <342124.rc1760382308@nixpkgs.nixlore.dev>
References: <342124@nixpkgs.nixlore.dev> <342124.rc1760382308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342124#discussion_r1760734944
X-GitHub-Login: jian-lin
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

Yes, please open a new PR for that.  Add your entry to that file in the first commit and then add your maintainer id to gn-mode in the second commit. 

You can ping me to merge that PR .
