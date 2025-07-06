From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add two MCP servers for use with the Lean proof assistant
Date: Sun, 06 Jul 2025 07:53:07 +0000
Message-ID: <422796.rc2188088741@nixpkgs.nixlore.dev>
In-Reply-To: <422796.r2991061688@nixpkgs.nixlore.dev>
References: <422796@nixpkgs.nixlore.dev> <422796.r2991061688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422796#discussion_r2188088741
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openai-agents/package.nix b/pkgs/by-name/op/openai-agents/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      - Guardrails: Enable the inputs to agents to be validated
> +      - Function tools: Turn any Python function into a tool
> +      - Tracing: Built-in tracing for debugging and monitoring
> +    '';
> +    homepage = "https://github.com/openai/openai-agents-python";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];
> +  };

This package is a pure library with no executables, put it into `python-modules`
