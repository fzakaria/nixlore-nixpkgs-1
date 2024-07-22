From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Mon, 22 Jul 2024 02:18:44 +0000
Message-ID: <329008.rc1685884515@nixpkgs.nixlore.dev>
In-Reply-To: <329008.rc1685825476@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev> <329008.rc1685825476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#discussion_r1685884515
X-GitHub-Login: AndersonTorres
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

As I understood from their Git homepage, https://github.com/emacsmirror/, they keep mirrors from MELPA packages and other repos too. 
Abandoned repos are sent to Attic and receive minimal maintenance there.

About that package specifically, I don't know. 
Maybe it was useful for them at some moment, and they kept it.
