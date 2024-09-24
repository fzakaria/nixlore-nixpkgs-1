From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.3.21 -> 0.3.28
Date: Tue, 24 Sep 2024 01:01:49 +0000
Message-ID: <343205.rc1772398479@nixpkgs.nixlore.dev>
In-Reply-To: <343205.patch.1adf6de480f4@nixpkgs.nixlore.dev>
References: <343205@nixpkgs.nixlore.dev> <343205.patch.1adf6de480f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343205#discussion_r1772398479
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colbert-ai/default.nix b/pkgs/development/python-modules/colbert-ai/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    torch
> +    faiss
> +  ];
> +
> +  pythonImportsCheck = [ "colbert" ];
> +
> +  meta = {
> +    description = "ColBERT is a fast and accurate retrieval model, enabling scalable BERT-based search over large text collections in tens of milliseconds.";

```suggestion
    description = "Fast and accurate retrieval model, enabling scalable BERT-based search over large text collections in tens of milliseconds";
```

> - Not start with definite (“The”) or indefinite (“A”/“An”) article.
> - Not start with the package name.
>   - More generally, it should not refer to the package name.
> - Not end with a period (or any punctuation for that matter).

https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
