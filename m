From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init haystack
Date: Tue, 07 Nov 2023 15:17:47 +0000
Message-ID: <265845.rc1385088369@nixpkgs.nixlore.dev>
In-Reply-To: <265845@nixpkgs.nixlore.dev>
References: <265845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265845#discussion_r1385088369
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/haystack/default.nix b/pkgs/development/python-modules/haystack/default.nix
> @@ -0,0 +1,307 @@
> [...]
> +  doCheck = false;
> +
> +
> +  pythonImportsCheck = [ "haystack" ];
> +
> +  meta = with lib; {
> +    description = "LLM orchestration framework to build customizable, production-ready LLM applications. Connect components (models, vector DBs, file converters) to pipelines or agents that can interact with your data. With advanced retrieval methods, it's best suited for building RAG, question answering, semantic search or conversational agent chatbots";
> +    homepage = "https://github.com/deepset-ai/haystack";

```suggestion
    homepage = "https://github.com/deepset-ai/haystack";
    changelog = "https://github.com/deepset-ai/haystack/releases/tag/${src.rev}";
```
I'd like to add meta.changelog for future updates.
