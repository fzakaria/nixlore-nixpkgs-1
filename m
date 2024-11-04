From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: Don't add nix to melpa updater shell
Date: Mon, 04 Nov 2024 07:05:50 +0000
Message-ID: <353586.rc1827265430@nixpkgs.nixlore.dev>
In-Reply-To: <353586.rc1827256068@nixpkgs.nixlore.dev>
References: <353586@nixpkgs.nixlore.dev> <353586.rc1827256068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353586#discussion_r1827265430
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

Pinning dependencies is good for reproducibility.  But yeah, generally, nix itself is not considered as a dependency.
