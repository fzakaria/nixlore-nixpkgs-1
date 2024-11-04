From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: Don't add nix to melpa updater shell
Date: Mon, 04 Nov 2024 06:58:15 +0000
Message-ID: <353586.rc1827258513@nixpkgs.nixlore.dev>
In-Reply-To: <353586.rc1827256068@nixpkgs.nixlore.dev>
References: <353586@nixpkgs.nixlore.dev> <353586.rc1827256068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353586#discussion_r1827258513
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
> @@ -36,7 +36,6 @@ let
>  in pkgs.mkShell {
>    packages = [
>      pkgs.git
> -    pkgs.nix

I don't see why we would want to add it again, and if we would we could revert the commit.
I prefer not to leave junk around.
