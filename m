From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextjs-ollama-llm-ui: 1.1.0 -> 1.2.0
Date: Wed, 05 Feb 2025 18:37:24 +0000
Message-ID: <379364.rc1943476377@nixpkgs.nixlore.dev>
In-Reply-To: <379364.patch.f67cf4cf2b7c@nixpkgs.nixlore.dev>
References: <379364@nixpkgs.nixlore.dev> <379364.patch.f67cf4cf2b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379364#discussion_r1943476377
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix b/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix
> @@ -91,7 +91,7 @@ buildNpmPackage {
>  
>    meta = {
>      description = "Simple chat web interface for Ollama LLMs";
> -    changelog = "https://github.com/jakobhoeg/nextjs-ollama-llm-ui/releases/tag/v${version}";
> +    changelog = "https://github.com/jakobhoeg/nextjs-ollama-llm-ui/releases/tag/v.${version}";

```suggestion
    changelog = "https://github.com/jakobhoeg/nextjs-ollama-llm-ui/releases/tag/${tag}";
```
