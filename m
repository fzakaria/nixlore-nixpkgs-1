From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add claude-code, leanexplore, lean-lsp-mcp, and openai-agents packages
Date: Fri, 04 Jul 2025 08:41:50 +0000
Message-ID: <422340.rc2184750717@nixpkgs.nixlore.dev>
In-Reply-To: <422340.patch.1139e7434d7a@nixpkgs.nixlore.dev>
References: <422340@nixpkgs.nixlore.dev> <422340.patch.1139e7434d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422340#discussion_r2184750717
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    longDescription = ''
> +      A Model Context Protocol (MCP) server that provides access to Lean 4 theorem prover
> +      functionality. This allows AI assistants and other tools to interact with Lean projects,
> +      query definitions, and get theorem proving assistance.
> +    '';
> +    homepage = "https://github.com/oOo0oOo/lean-lsp-mcp";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

[nitpick] No maintainers are specified; adding maintainers will help with long-term upkeep and issue triage.
```suggestion
    maintainers = with lib.maintainers; [ lib.maintainers.teams.nixpkgs ];
```
