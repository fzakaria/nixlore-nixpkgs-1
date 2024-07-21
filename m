From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Sun, 21 Jul 2024 22:40:03 +0000
Message-ID: <329008.rc1685825053@nixpkgs.nixlore.dev>
In-Reply-To: <329008.patch.23e718e21e40@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev> <329008.patch.23e718e21e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#discussion_r1685825053
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
> @@ -3,27 +3,30 @@ let
> [...]
> -      version = "1";
> +      version = "0-unstable-2019-06-07";
> +
>        src = pkgs.fetchFromGitHub {
> -        owner = "bendlas";
> -        repo = "emacs-promise";
> +        owner = "emacsmirror";
> +        repo = "promise";

I slightly against this change because I do not see any benefit of it and it adds "noise" to `git blame`.
