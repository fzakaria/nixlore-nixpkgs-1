From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: add updateScript's
Date: Mon, 22 Jul 2024 02:21:35 +0000
Message-ID: <329005.rc1685885887@nixpkgs.nixlore.dev>
In-Reply-To: <329005@nixpkgs.nixlore.dev>
References: <329005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329005#discussion_r1685885887
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
> @@ -19,17 +20,19 @@ melpaBuild {
>  
>    patches = [
>      (substituteAll {
> -      src = ./codeium.el.patch;
> -      codeium = "${pkgs.codeium}/bin/codeium_language_server";
> +      src = ./0000-set-codeium-command-executable.patch;

Please factor out this renaming into a separate commit.
