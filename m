From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Wed, 04 Dec 2024 13:51:54 +0000
Message-ID: <359718.rc1869559768@nixpkgs.nixlore.dev>
In-Reply-To: <359718.patch.751082e0a3dd@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.patch.751082e0a3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1869559768
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/embedchain/default.nix b/pkgs/development/python-modules/embedchain/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    requests
> +    openai
> +    chromadb
> +    posthog
> +    rich
> +    beautifulsoup4
> +    pypdf
> +    google-cloud-aiplatform

```suggestion
```
`google-cloud-aiplatform` is an optional dependency.
https://github.com/mem0ai/mem0/blob/c6b903595626c02505c3b49ba10946387f2684b4/embedchain/pyproject.toml#L121
