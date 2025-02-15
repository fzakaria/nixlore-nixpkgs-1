From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-anthropic: init at 0.12
Date: Sat, 15 Feb 2025 00:52:34 +0000
Message-ID: <382108.rc1956960304@nixpkgs.nixlore.dev>
In-Reply-To: <382108.patch.3f8e227f543b@nixpkgs.nixlore.dev>
References: <382108@nixpkgs.nixlore.dev> <382108.patch.3f8e227f543b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382108#discussion_r1956960304
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  pythonImportsCheck = [ "llm_anthropic" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "LLM access to models by Anthropic, including the Claude series";
> +    homepage = "https://github.com/simonw/llm-anthropic";

```suggestion
    homepage = "https://github.com/simonw/llm-anthropic";
    changelog = "https://github.com/simonw/llm-anthropic/releases/tag/${version}/CHANGELOG.md"
```
