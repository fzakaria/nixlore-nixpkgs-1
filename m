From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add overview information for redirects checks
Date: Sat, 10 May 2025 17:49:23 +0000
Message-ID: <405649.rc2083256707@nixpkgs.nixlore.dev>
In-Reply-To: <405649.rc2082555428@nixpkgs.nixlore.dev>
References: <405649@nixpkgs.nixlore.dev> <405649.rc2082555428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405649#discussion_r2083256707
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -42,7 +42,19 @@ It is a daemon, that:
> [...]
>  3. opens the manual in the default browser
>  
> -### Testing redirects
> +### Redirects check
> +
> +In order to improve the reading experience of the manuals, since [PR 353513](https://github.com/NixOS/nixpkgs/pull/353513), documentation anchors are checked in CI so that they always redirect to a relevant section instead of failing. For example, if support for a package is dropped, resulting in its deletion from the package set, the anchor leading to its documentation should redirect to the release notes section where this case is explained.
> +
> +The checks are done directly by `nixos-render-docs`, by comparing with a collection of identifiers in `redirects.json` files. More information is provided in `nrd`'s [README](../pkgs/by-name/ni/nixos-render-docs/README.md).

The last part is becoming more about workflow with redirects, which I'm not too sure how much to put only in its README to link to it.

I'll postpone working on these changes until I commit the redirects documentation to have a clearer picture here.
