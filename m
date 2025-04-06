From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.1 -> 29.4
Date: Sun, 06 Apr 2025 05:58:39 +0000
Message-ID: <396416.rc2030047673@nixpkgs.nixlore.dev>
In-Reply-To: <396416.r2745045372@nixpkgs.nixlore.dev>
References: <396416@nixpkgs.nixlore.dev> <396416.r2745045372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396416#discussion_r2030047673
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13094,7 +13094,6 @@ with pkgs;
>      emacs30-nox
>      emacs30-pgtk
>  
> -    emacs28-macport

I do not think removing packages is [allowed](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases) to be backported.  As a result, it is better to remove `emacs28-macport` in another PR so that this PR (29.1 -> 29.4) can be backported by bot.  If this PR contains the package removal, you have to do manual backport to exclude the package removal.
