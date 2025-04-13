From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: reformat nix code blocks using `nixfmt-rfc-style`
Date: Sun, 13 Apr 2025 14:52:25 +0000
Message-ID: <397142.rc2041141484@nixpkgs.nixlore.dev>
In-Reply-To: <397142.rc2041134463@nixpkgs.nixlore.dev>
References: <397142@nixpkgs.nixlore.dev> <397142.rc2041134463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397142#discussion_r2041141484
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

I have tried this, it seems that it doesn't work as it should. I don't really understand why
