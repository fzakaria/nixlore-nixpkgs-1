From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: reformat nix code blocks using `nixfmt-rfc-style`
Date: Sun, 13 Apr 2025 14:53:52 +0000
Message-ID: <397142.rc2041141745@nixpkgs.nixlore.dev>
In-Reply-To: <397142.rc2041133672@nixpkgs.nixlore.dev>
References: <397142@nixpkgs.nixlore.dev> <397142.rc2041133672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397142#discussion_r2041141745
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/tests/check-nix-code-blocks.nix b/doc/tests/check-nix-code-blocks.nix
> @@ -0,0 +1,27 @@
> [...]
> +  ''
> +    set +e
> +
> +    mdcr --check --config ${./mdcr-config.toml} ${./..}
> +
> +    if [ $? -ne 0 ]; then
> +      echo -e "Error: mdcr command failed. Please make sure the Nix code snippets in Markdown files are correctly formatted.\n"
> +      echo -e "Run this command from the root path to fix: mdcr --log debug --config doc/tests/mdcr-config.toml doc/\n"

Done.
