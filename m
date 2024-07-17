From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.llm-claude-3: init at v0.4
Date: Wed, 17 Jul 2024 07:24:19 +0000
Message-ID: <327800.rc1680555808@nixpkgs.nixlore.dev>
In-Reply-To: <327800.patch.3b0fd8372b10@nixpkgs.nixlore.dev>
References: <327800@nixpkgs.nixlore.dev> <327800.patch.3b0fd8372b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327800#discussion_r1680555808
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-claude-3/default.nix b/pkgs/development/python-modules/llm-claude-3/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    description = "LLM plugin for interacting with the Claude 3 family of models";
> +    homepage = "https://github.com/simonw/llm-claude-3";
> +    license = licenses.asl20;
> +    maintainers = builtins.attrValues { inherit (maintainers) jkachmar; };

```suggestion
    maintainers = with lib.maintainers; [ jkachmar ];
```
