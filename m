From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 27 Nov 2024 14:09:13 +0000
Message-ID: <357383.rc1860729077@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1860729077
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
> @@ -47,23 +47,49 @@ def __str__(self):
> [...]
>      - {"\n    - ".join(self.identifiers_without_redirects)}
> 
>      This can happen when an identifier was added or renamed.
> -    Please update doc/redirects.json or nixos/doc/manual/redirects.json!
> -""") # TODO: add tooling in the development shell to do that automatically and point to that command
> +
> +    Added new content?
> +        redirects add-content <identifier> <path>

The `<idenfier> <path>` doesn't show in the browser output when running changes with` devmode`
