From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 27 Nov 2024 09:21:25 +0000
Message-ID: <357383.rc1860288068@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1860288068
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
> @@ -0,0 +1,134 @@
> [...]
> +    new_redirects[new_identifier].insert(0, f"{current_path}#{new_identifier}")
> +    return new_redirects
> +
> +
> +def remove_and_redirect(
> +    redirects: dict[str, list[str]],
> +    old_identifier: str,
> +    new_path: str,

```suggestion
```

This is not needed and, unsurprisingly, not used.
