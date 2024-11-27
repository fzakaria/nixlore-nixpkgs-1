From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 27 Nov 2024 09:17:26 +0000
Message-ID: <357383.rc1860281657@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1860281657
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
> @@ -47,23 +47,49 @@ def __str__(self):
> [...]
> +
> +    Moved existing content to a different output path?
> +        redirects move-content <identifier> <path>
> +
> +    Renamed existing identifiers?
> +        redirects rename-identifier <old-identifier> <new-identifier>
> +
> +    Removed content? (good for redirecting deprecations to new content or release notes)

```suggestion
    Removed content? Redirect to alternatives or relevant release notes.
```
