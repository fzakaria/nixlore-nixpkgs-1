From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Tue, 05 Nov 2024 11:10:05 +0000
Message-ID: <353513.rc1829167713@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1829167713
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/redirects.py
> @@ -0,0 +1,209 @@
> [...]
> +        client_paths_with_server_redirects=None,
> +        conflicting_anchors=None,
> +        divergent_redirects=None,
> +        identifiers_missing_current_outpath=None,
> +        identifiers_without_redirects=None,
> +        orphan_identifiers=None
> +    ):
> +        self.client_paths_with_server_redirects = client_paths_with_server_redirects or []

This is a dict elsewhere. Please make type annotations to make sure you're wiring it correctly
