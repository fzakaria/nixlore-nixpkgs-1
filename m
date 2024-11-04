From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: Don't add nix to melpa updater shell
Date: Mon, 04 Nov 2024 06:54:11 +0000
Message-ID: <353586.rc1827256068@nixpkgs.nixlore.dev>
In-Reply-To: <353586.patch.15e07bd8205e@nixpkgs.nixlore.dev>
References: <353586@nixpkgs.nixlore.dev> <353586.patch.15e07bd8205e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353586#discussion_r1827256068
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
> @@ -36,7 +36,6 @@ let
>  in pkgs.mkShell {
>    packages = [
>      pkgs.git
> -    pkgs.nix

What about commenting this out and linking https://github.com/NixOS/nixpkgs/issues/349791 in the comment in case we want to revert this in the future?
