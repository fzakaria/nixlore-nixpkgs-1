From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.langchain-openai: init at 0.1.17
Date: Thu, 18 Jul 2024 20:54:40 +0000
Message-ID: <328207.rc1683492876@nixpkgs.nixlore.dev>
In-Reply-To: <328207.patch.3b81fc1460d6@nixpkgs.nixlore.dev>
References: <328207@nixpkgs.nixlore.dev> <328207.patch.3b81fc1460d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328207#discussion_r1683492876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +  pythonImportsCheck = [ "langchain_openai" ];
> +
> +  passthru = {
> +    updateScript = langchain-core.updateScript;
> +  };
> +
> +  meta = {
> +    description = "An integration package connecting OpenAI and LangChain";

```suggestion
    description = "Integration package connecting OpenAI and LangChain";
```
