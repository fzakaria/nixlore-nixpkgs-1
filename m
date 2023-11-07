From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init haystack
Date: Tue, 07 Nov 2023 15:14:03 +0000
Message-ID: <265845.rc1385082101@nixpkgs.nixlore.dev>
In-Reply-To: <265845@nixpkgs.nixlore.dev>
References: <265845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265845#discussion_r1385082101
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/haystack/default.nix b/pkgs/development/python-modules/haystack/default.nix
> @@ -0,0 +1,307 @@
> [...]
> +  # the setup for test is intensive, hopefully can be done at some point
> +  doCheck = false;
> +
> +
> +  pythonImportsCheck = [ "haystack" ];
> +
> +  meta = with lib; {
> +    description = "LLM orchestration framework to build customizable, production-ready LLM applications. Connect components (models, vector DBs, file converters) to pipelines or agents that can interact with your data. With advanced retrieval methods, it's best suited for building RAG, question answering, semantic search or conversational agent chatbots";

```suggestion
    description = "LLM orchestration framework to build customizable, production-ready LLM applications";
```
It's too long to read.
