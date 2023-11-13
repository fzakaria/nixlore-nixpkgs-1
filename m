From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.bentoml: 1.1.7 -> 1.1.9
Date: Mon, 13 Nov 2023 14:47:44 +0000
Message-ID: <267169.rc1391215007@nixpkgs.nixlore.dev>
In-Reply-To: <267169.patch.0cf0e6713406@nixpkgs.nixlore.dev>
References: <267169@nixpkgs.nixlore.dev> <267169.patch.0cf0e6713406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267169#discussion_r1391215007
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bentoml/default.nix b/pkgs/development/python-modules/bentoml/default.nix
> @@ -150,7 +150,7 @@ buildPythonPackage {
>      pip-tools
>      prometheus-client
>      psutil
> -    pynvml
> +    nvidia-py-ml

```suggestion
    nvidia-ml-py
```
