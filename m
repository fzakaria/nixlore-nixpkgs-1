From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.oryx: init at 0.2.7
Date: Mon, 30 Sep 2024 09:04:07 +0000
Message-ID: <345450.rc1780708648@nixpkgs.nixlore.dev>
In-Reply-To: <345450.patch.1ccb718ccff2@nixpkgs.nixlore.dev>
References: <345450@nixpkgs.nixlore.dev> <345450.patch.1ccb718ccff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345450#discussion_r1780708648
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oryx/default.nix b/pkgs/development/python-modules/oryx/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    inference-gym
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    description = "Oryx is a library for probabilistic programming and deep learning built on top of Jax";

```suggestion
    description = "Library for probabilistic programming and deep learning built on top of Jax";
```
