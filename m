From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorchviz: init at 0.0.2-unstable-2024-12-30
Date: Tue, 08 Jul 2025 03:13:46 +0000
Message-ID: <421814.rc2191388177@nixpkgs.nixlore.dev>
In-Reply-To: <421814.patch.9634b738df06@nixpkgs.nixlore.dev>
References: <421814@nixpkgs.nixlore.dev> <421814.patch.9634b738df06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421814#discussion_r2191388177
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorchviz/default.nix b/pkgs/development/python-modules/pytorchviz/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  unittestFlagsArray = [ "test/" ];
> +
> +  pythonImportsCheck = [ "torchviz" ];
> +
> +  meta = {
> +    description = "A small package to create visualizations of PyTorch execution graphs";

```suggestion
    description = "Small package to create visualizations of PyTorch execution graphs";
```
