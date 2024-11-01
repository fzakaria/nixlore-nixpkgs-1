From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytorch-bench: init at unstable-2024-07-18
Date: Fri, 01 Nov 2024 14:28:28 +0000
Message-ID: <352827.rc1825885930@nixpkgs.nixlore.dev>
In-Reply-To: <352827.patch.41c9bb7209f9@nixpkgs.nixlore.dev>
References: <352827@nixpkgs.nixlore.dev> <352827.patch.41c9bb7209f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352827#discussion_r1825885930
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchprofile/default.nix b/pkgs/development/python-modules/torchprofile/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pythonImportsCheck = [
> +    "torchprofile"
> +  ];
> +
> +  meta = {
> +    description = "A general and accurate MACs / FLOPs profiler for PyTorch models";
> +    homepage = "https://github.com/zhijian-liu/torchprofile";
> +    license = lib.licenses.mit;

```suggestion
    homepage = "https://github.com/zhijian-liu/torchprofile";
    changelog = "https://github.com/zhijian-liu/torchprofile/releases/tag/v${version}";
    license = lib.licenses.mit;
```
