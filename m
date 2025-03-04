From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Tue, 04 Mar 2025 04:15:44 +0000
Message-ID: <351056.rc1978579717@nixpkgs.nixlore.dev>
In-Reply-To: <351056@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1978579717
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/emacs.section.md b/doc/packages/emacs.section.md
> @@ -20,7 +28,15 @@ The Emacs package comes with some extra helpers to make it easier to configure.
>  }
>  ```
>  
> -You can install it like any other packages via `nix-env -iA myEmacs`. However, this will only install those packages. It will not `configure` them for us. To do this, we need to provide a configuration file. Luckily, it is possible to do this from within Nix! By modifying the above example, we can make Emacs load a custom config file. The key is to create a package that provides a `default.el` file in `/share/emacs/site-start/`. Emacs knows to load this file automatically when it starts.
> +This custom package can be installed like any other one, via `nix-env -iA myEmacs`.
> +
> +However, this expression merely installs the package; no configuration happens here. Such a configuration requires an Elisp file crafted for this purpose.

> we need to provide a configuration file.

vs 

> Such a configuration requires an Elisp file crafted for this purpose.

I find the old sentence is more clear.
