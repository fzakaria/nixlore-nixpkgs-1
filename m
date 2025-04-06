From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.1 -> 29.4
Date: Sun, 06 Apr 2025 06:00:55 +0000
Message-ID: <396416.rc2030048211@nixpkgs.nixlore.dev>
In-Reply-To: <396416.r2745045372@nixpkgs.nixlore.dev>
References: <396416@nixpkgs.nixlore.dev> <396416.r2745045372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396416#discussion_r2030048211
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

In addition, removing packages needs to add release notes and package aliases.  See my comment [here](https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2020332891).
