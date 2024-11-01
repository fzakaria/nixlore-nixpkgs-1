From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytorch-bench: init at unstable-2024-07-18
Date: Fri, 01 Nov 2024 21:16:03 +0000
Message-ID: <352827.rc1826304150@nixpkgs.nixlore.dev>
In-Reply-To: <352827.rc1826272136@nixpkgs.nixlore.dev>
References: <352827@nixpkgs.nixlore.dev> <352827.rc1826272136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352827#discussion_r1826304150
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchprofile/default.nix b/pkgs/development/python-modules/torchprofile/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "torchprofile"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/zhijian-liu/torchprofile/releases/tag/v${version}";
> +    description = "A general and accurate MACs / FLOPs profiler for PyTorch models";

Fixed, thanks !
