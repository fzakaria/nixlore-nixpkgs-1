From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.llama-index: init at 0.9.13
Date: Fri, 15 Dec 2023 12:31:08 +0000
Message-ID: <273251.rc1427924694@nixpkgs.nixlore.dev>
In-Reply-To: <273251.patch.e201a3d5c380@nixpkgs.nixlore.dev>
References: <273251@nixpkgs.nixlore.dev> <273251.patch.e201a3d5c380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273251#discussion_r1427924694
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-index/default.nix b/pkgs/development/python-modules/llama-index/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    transformers
> +    torch
> +    nltk
> +    aiostream
> +  ];
> +
> +  meta = with lib; {
> +    description = "LlamaIndex (formerly GPT Index) is a data framework for your LLM applications ";

```suggestion
    description = "Interface between LLMs and your data";
```
> https://github.com/run-llama/llama_index/blob/b4e7537eacceffa36c0931a15df3fad311997a3a/pyproject.toml#L27C16-L27C52

> For brevity, don’t repeat the name of package — just describe what it does.
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
