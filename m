From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Sun, 21 Jul 2024 23:29:39 +0000
Message-ID: <329008.rc1685832923@nixpkgs.nixlore.dev>
In-Reply-To: <329008.rc1685825476@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev> <329008.rc1685825476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#discussion_r1685832923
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

Well,  we are using very specific `rev` 's for semaphore and promise, and the emacsmirror is a reliable backup.
