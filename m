From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Sun, 21 Jul 2024 22:45:01 +0000
Message-ID: <329008.rc1685825793@nixpkgs.nixlore.dev>
In-Reply-To: <329008.patch.23e718e21e40@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev> <329008.patch.23e718e21e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#discussion_r1685825793
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
> @@ -3,27 +3,30 @@ let
> [...]
> -      version = "1";
> -      packageRequires = [ promise ];
> +      version = "0-unstable-2019-06-07";
> +
>        src = pkgs.fetchFromGitHub {
> -        owner = "webnf";
> -        repo = "semaphore.el";
> +        owner = "emacsmirror";

Same as above.
