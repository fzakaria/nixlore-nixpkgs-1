From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.wandb: 0.16.0 -> 0.18.5
Date: Tue, 22 Oct 2024 16:17:22 +0000
Message-ID: <350098.rc1811029149@nixpkgs.nixlore.dev>
In-Reply-To: <350098.rc1810983062@nixpkgs.nixlore.dev>
References: <350098@nixpkgs.nixlore.dev> <350098.rc1810983062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350098#discussion_r1811029149
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kubernetes-asyncio/default.nix b/pkgs/development/python-modules/kubernetes-asyncio/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    "kubernetes_asyncio"
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  __darwinAllowLocalNetworking = true;

Apparently, it will just be removed from the derivation arguments and we can still use it without any problem.
