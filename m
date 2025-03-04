From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Tue, 04 Mar 2025 04:14:43 +0000
Message-ID: <351056.rc1978579179@nixpkgs.nixlore.dev>
In-Reply-To: <351056@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1978579179
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/emacs.section.md b/doc/packages/emacs.section.md
> @@ -1,8 +1,16 @@
> [...]
> +[Emacs](https://www.gnu.org/software/emacs/) is the advanced, extensible, customizable, self-documenting editor.
> +
> +At its core is an interpreter for Emacs Lisp (shortly, Elisp), a dialect of the Lisp programming language with extensions to support text editing.
> +
>  ## Configuring Emacs {#sec-emacs-config}
>  
> -The Emacs package comes with some extra helpers to make it easier to configure. `emacs.pkgs.withPackages` allows you to manage packages from ELPA. This means that you will not have to install that packages from within Emacs. For instance, if you wanted to use `company` `counsel`, `flycheck`, `ivy`, `magit`, `projectile`, and `use-package` you could use this as a `~/.config/nixpkgs/config.nix` override:
> +Nixpkgs provides a framework that leverages Emacs via Nix.

> The Emacs package comes with some extra helpers to make it easier to configure.

vs

> Nixpkgs provides a framework that leverages Emacs via Nix.

I find the old sentence is more easy to read/understand.

Also, `a framework that leverages Emacs via Nix` feels wrong to me.  Maybe `a framework to leverage Emacs via Nix`?  I am not a native English speaker though.
