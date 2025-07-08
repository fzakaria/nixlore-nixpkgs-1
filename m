From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add two MCP servers for use with the Lean proof assistant
Date: Tue, 08 Jul 2025 07:39:40 +0000
Message-ID: <422796.rc2191729794@nixpkgs.nixlore.dev>
In-Reply-To: <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
References: <422796@nixpkgs.nixlore.dev> <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422796#discussion_r2191729794
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  build-system = with python3.pkgs; [ setuptools ];
> +
> +  dependencies = with python3.pkgs; [
> +    leanclient
> +    mcp
> +  ];
> +
> +  dontCheckRuntimeDeps = true;

Can you explain why ?
