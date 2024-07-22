From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Mon, 22 Jul 2024 00:15:22 +0000
Message-ID: <329008.rc1685842410@nixpkgs.nixlore.dev>
In-Reply-To: <329008.rc1685825476@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev> <329008.rc1685825476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#discussion_r1685842410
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

I do not see why emacsmirror is more reliable than the original repo.  Could you tell me the reason behind it?  Does emacsmirror have a policy of never deleting a mirrored repo?  BTW, I am curious why this specific repo is mirrored.
