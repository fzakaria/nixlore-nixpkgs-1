From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensearch-cli: init at 1.2.0
Date: Wed, 27 Dec 2023 09:17:10 +0000
Message-ID: <277065.rc1436870764@nixpkgs.nixlore.dev>
In-Reply-To: <277065.r1796938869@nixpkgs.nixlore.dev>
References: <277065@nixpkgs.nixlore.dev> <277065.r1796938869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277065#discussion_r1436870764
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/opensearch/cli.nix b/pkgs/servers/search/opensearch/cli.nix
> @@ -0,0 +1,42 @@
> [...]
> +      --zsh <($out/bin/opensearch-cli completion zsh) \
> +      --fish <($out/bin/opensearch-cli completion fish)
> +  '';
> +
> +  meta = {
> +    description = "A full-featured command line interface (CLI) for OpenSearch.";
> +    homepage = "https://github.com/opensearch-project/opensearch-cli";
> +    license = lib.licenses.asl20;

Could you add `meta.mainProgram` ?
