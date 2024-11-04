From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Mon, 04 Nov 2024 08:06:37 +0000
Message-ID: <353513.rc1827322347@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1827322347
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/redirects.py
> @@ -0,0 +1,238 @@
> [...]
> +
> +    _errors: list[RedirectsError] = field(default_factory=list)
> +
> +    def validate(self, xref_targets: dict[str, XrefTarget]):
> +        """
> +        Parse redirects from an static set of identifier-locations pairs
> +
> +        - Ensure semantic correctness of the set of redirects

```suggestion
        - Ensure semantic correctness of the set of redirects, catching the following errors:
```
