From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add overview information for redirects checks
Date: Fri, 09 May 2025 21:42:48 +0000
Message-ID: <405649.rc2082541616@nixpkgs.nixlore.dev>
In-Reply-To: <405649.rc2082530793@nixpkgs.nixlore.dev>
References: <405649@nixpkgs.nixlore.dev> <405649.rc2082530793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405649#discussion_r2082541616
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -42,7 +42,19 @@ It is a daemon, that:
> [...]
> +
> +The checks are done directly by `nixos-render-docs`, by comparing with a collection of identifiers in `redirects.json` files. More information is provided in `nrd`'s [README](../pkgs/by-name/ni/nixos-render-docs/README.md).
> +
> +#### Managing identifiers inside redirects.json files
> +
> +In order to manipulate the `redirects.json`, the `redirects` utility is accessible from the shell provided in the source directory.
> +
> +While more documentation is provided, you can read its [source code](../pkgs/by-name/ni/nixos-render-docs-redirects/src).

I guess we want to say something like "run `redirects` and follow the instructions"?
