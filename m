From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 27 Nov 2024 09:56:04 +0000
Message-ID: <357383.rc1860352974@nixpkgs.nixlore.dev>
In-Reply-To: <357383.rc1860284909@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.rc1860284909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1860352974
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
> @@ -0,0 +1,134 @@
> [...]
> +    # Insert the new identifier in alphabetical order
> +    new_redirects = list(redirects.items())
> +    insertion_index = 0
> +    for i, (key, _) in enumerate(new_redirects):
> +        if identifier > key:
> +            insertion_index = i + 1
> +        else:
> +            break

Ah right, had overlooked that!
