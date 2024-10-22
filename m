From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.wandb: 0.16.0 -> 0.18.5
Date: Tue, 22 Oct 2024 15:46:58 +0000
Message-ID: <350098.rc1810983062@nixpkgs.nixlore.dev>
In-Reply-To: <350098.patch.e4f927aa3758@nixpkgs.nixlore.dev>
References: <350098@nixpkgs.nixlore.dev> <350098.patch.e4f927aa3758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350098#discussion_r1810983062
X-GitHub-Login: samuela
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

It looks like this is deprecated/renamed:
https://github.com/NixOS/nixpkgs/blob/7783a48f3858b2783be21167118735ae8407e064/pkgs/stdenv/generic/make-derivation.nix#L130-L137
but I'm not able to find any docs pointing to why or what to use instead.

Perhaps @NixOS/darwin-maintainers might be able to help us?
