From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Thu, 13 Mar 2025 01:14:52 +0000
Message-ID: <351056.rc1992503576@nixpkgs.nixlore.dev>
In-Reply-To: <351056.rc1978579483@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.rc1978579483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1992503576
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/emacs.section.md b/doc/packages/emacs.section.md
> @@ -1,8 +1,16 @@
> [...]
> +At its core is an interpreter for Emacs Lisp (shortly, Elisp), a dialect of the Lisp programming language with extensions to support text editing.
> +
>  ## Configuring Emacs {#sec-emacs-config}
>  
> -The Emacs package comes with some extra helpers to make it easier to configure. `emacs.pkgs.withPackages` allows you to manage packages from ELPA. This means that you will not have to install that packages from within Emacs. For instance, if you wanted to use `company` `counsel`, `flycheck`, `ivy`, `magit`, `projectile`, and `use-package` you could use this as a `~/.config/nixpkgs/config.nix` override:
> +Nixpkgs provides a framework that leverages Emacs via Nix.
> +
> +`emacs.pkgs.withPackages` allows managing packages from various Elisp package repositories (ELPA, MELPA etc.) and even third-party stand-alone packages from Nix, without relying on Emacs to download and install them.

I will remove this commit.
