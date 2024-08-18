From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sun, 18 Aug 2024 12:14:24 +0000
Message-ID: <334715.rc1720963267@nixpkgs.nixlore.dev>
In-Reply-To: <334715.patch.ffc8e10d0894@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.patch.ffc8e10d0894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720963267
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-checkpoint/default.nix b/pkgs/development/python-modules/langgraph-checkpoint/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  passthru = {
> +    updateScript = langgraph-sdk.updateScript;
> +  };
> +
> +  meta = {
> +    description = "Library with base interfaces for LangGraph checkpoint savers";
> +    homepage = "https://github.com/langchain-ai/langgraph";

```suggestion
    homepage = "https://github.com/langchain-ai/langgraph/tree/main/libs/checkpoint";
```
