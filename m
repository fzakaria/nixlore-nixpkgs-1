From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: set 30 as default version and remove 28
Date: Sat, 01 Mar 2025 20:45:52 +0000
Message-ID: <386173.rc1976488994@nixpkgs.nixlore.dev>
In-Reply-To: <386173.patch.6233642b9a33@nixpkgs.nixlore.dev>
References: <386173@nixpkgs.nixlore.dev> <386173.patch.6233642b9a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386173#discussion_r1976488994
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13178,14 +13174,14 @@ with pkgs;
> [...]
>    emacs-macport = emacs29-macport;
> -  emacs = emacs29;
> -  emacs-gtk = emacs29-gtk3;
> -  emacs-nox = emacs29-nox;
> +  emacs = emacs30;
> +  emacs-gtk = emacs30-gtk3;
> +  emacs-nox = emacs30-nox;
> +  emacs-pgtk = emacs30-pgtk;

Probably we should add a release note entry since there are breaking changes.  We did not do that before though.
