From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ollama: init at 0.8.1
Date: Tue, 15 Oct 2024 11:24:16 +0000
Message-ID: <344746.rc1800981917@nixpkgs.nixlore.dev>
In-Reply-To: <344746.patch.a739cd98f964@nixpkgs.nixlore.dev>
References: <344746@nixpkgs.nixlore.dev> <344746.patch.a739cd98f964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344746#discussion_r1800981917
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llm-ollama/package.nix b/pkgs/by-name/ll/llm-ollama/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "LLM plugin providing access to Ollama models using HTTP API";
> +    homepage = "https://github.com/taketwo/llm-ollama";
> +    changelog = "https://github.com/taketwo/llm-ollama/releases/tag/${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ erethon ];

```suggestion
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ erethon ];
```
