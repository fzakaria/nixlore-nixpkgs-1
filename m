From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add overview information for redirects checks
Date: Fri, 09 May 2025 21:39:43 +0000
Message-ID: <405649.rc2082533774@nixpkgs.nixlore.dev>
In-Reply-To: <405649.patch.fbcd74372cee@nixpkgs.nixlore.dev>
References: <405649@nixpkgs.nixlore.dev> <405649.patch.fbcd74372cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405649#discussion_r2082533774
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -42,7 +42,19 @@ It is a daemon, that:
> [...]
> +
> +In order to improve the reading experience of the manuals, since [PR 353513](https://github.com/NixOS/nixpkgs/pull/353513), documentation anchors are checked in CI so that they always redirect to a relevant section instead of failing. For example, if support for a package is dropped, resulting in its deletion from the package set, the anchor leading to its documentation should redirect to the release notes section where this case is explained.
> +
> +The checks are done directly by `nixos-render-docs`, by comparing with a collection of identifiers in `redirects.json` files. More information is provided in `nrd`'s [README](../pkgs/by-name/ni/nixos-render-docs/README.md).
> +
> +#### Managing identifiers inside redirects.json files
> +
> +In order to manipulate the `redirects.json`, the `redirects` utility is accessible from the shell provided in the source directory.

```suggestion
Use the `redirects` utility from the development environment to manipulate redirections.
```
