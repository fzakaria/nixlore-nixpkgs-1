From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Mon, 22 Jul 2024 02:29:14 +0000
Message-ID: <329008.rc1685889601@nixpkgs.nixlore.dev>
In-Reply-To: <329008.rc1685825476@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev> <329008.rc1685825476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#discussion_r1685889601
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
> @@ -3,27 +3,30 @@ let
> [...]
>        pname = "promise";
> -      version = "1";
> +      version = "0-unstable-2019-06-07";
> +
>        src = pkgs.fetchFromGitHub {
> -        owner = "bendlas";
> -        repo = "emacs-promise";
> +        owner = "emacsmirror";

> The best way to add a package to the Emacsmirror, is to add it to Melpa instead. After it has been added there, it usually also appears on the mirror within a few days.

So they mirror all repos of MELPA packages and that's the reason `promise` is mirrored because it is on MELPA.

> If a package is no longer maintained upstream, it is usually moved from the Emacsmirror to the Emacsattic. Such packages are usually also removed from Melpa.

So emacsmirror is not more reliable than the original repo.
