From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Thu, 08 Aug 2024 00:18:15 +0000
Message-ID: <323927.rc1708192597@nixpkgs.nixlore.dev>
In-Reply-To: <323927.r2226432156@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.r2226432156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1708192597
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider/package.nix b/pkgs/by-name/ai/aider/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      llama-index-core
> +      llama-index-embeddings-huggingface
> +    ];
> +
> +  buildInputs = [ portaudio ];
> +
> +  nativeBuildInputs = with python3.pkgs; [ pythonRelaxDepsHook ];
> +

```suggestion
```
> For ease of use, both buildPythonPackage and buildPythonApplication will automatically add pythonRelaxDepsHook if either pythonRelaxDeps or pythonRemoveDeps is specified.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook
