From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Wed, 04 Dec 2024 14:04:20 +0000
Message-ID: <359718.rc1869590839@nixpkgs.nixlore.dev>
In-Reply-To: <359718.patch.230346aae211@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.patch.230346aae211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1869590839
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-cohere/default.nix b/pkgs/development/python-modules/langchain-cohere/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  passthru = {
> +    inherit (langchain-core) updateScript;
> +  };
> +
> +  meta = {
> +    description = "Cohere integrations with LangChain";
> +    downloadPage = "https://github.com/langchain-ai/langchain-cohere/releases/tag/libs%2Fcohere%2Fv${version}";
> +    homepage = "https://pypi.org/project/langchain-cohere/";

```suggestion
    homepage = "https://github.com/langchain-ai/langchain-cohere/tree/main/libs/cohere";
```
We prefer GitHub instead of PyPI. See other langchain modules.
