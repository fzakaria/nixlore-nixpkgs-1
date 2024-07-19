From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.langchain-openai: init at 0.1.17
Date: Fri, 19 Jul 2024 09:19:14 +0000
Message-ID: <328207.rc1684100516@nixpkgs.nixlore.dev>
In-Reply-To: <328207.patch.be1552f6bdde@nixpkgs.nixlore.dev>
References: <328207@nixpkgs.nixlore.dev> <328207.patch.be1552f6bdde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328207#discussion_r1684100516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  passthru = {
> +    updateScript = langchain-core.updateScript;
> +  };
> +
> +  meta = {
> +    description = "An integration package connecting OpenAI and LangChain";
> +    homepage = "https://github.com/langchain-ai/langchain";
> +    changelog = "https://github.com/langchain-ai/langchain/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/langchain-ai/langchain/releases/tag/langchain-mongodb==${version}";
```

Can you also check the other packages for similar things?
