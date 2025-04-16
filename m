From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: reformat nix code blocks using `nixfmt-rfc-style`
Date: Wed, 16 Apr 2025 08:12:54 +0000
Message-ID: <397142.rc2046356398@nixpkgs.nixlore.dev>
In-Reply-To: <397142.rc2041134463@nixpkgs.nixlore.dev>
References: <397142@nixpkgs.nixlore.dev> <397142.rc2041134463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397142#discussion_r2046356398
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/tests/check-nix-code-blocks.nix b/doc/tests/check-nix-code-blocks.nix
> @@ -0,0 +1,27 @@
> [...]
> +      markdown-code-runner
> +      nixfmt-rfc-style
> +    ];
> +  }
> +  ''
> +    set +e
> +
> +    mdcr --check --config ${./mdcr-config.toml} ${./..}

Test it quickly by doing:

```
nix build github:drupol/nixpkgs/push-pxwnzkyyyvzx#nixpkgs-manual.tests.check-nix-code-blocks -L
```

You can see that it doesn't find any errors.
