From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sat, 17 Aug 2024 08:55:23 +0000
Message-ID: <334715.rc1720743293@nixpkgs.nixlore.dev>
In-Reply-To: <334715.patch.e687a395ab78@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.patch.e687a395ab78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720743293
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  dependencies = [
> +    boto3
> +    langchain-core
> +    numpy
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

```suggestion
```
We don't need a simple update script since we already have it for python packages.
https://github.com/NixOS/nixpkgs/blob/835b107055bf83a142d84548730ed71c1f37dc38/pkgs/development/interpreters/python/mk-python-derivation.nix#L221-L224
