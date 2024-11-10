From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: enable vulkan support
Date: Sun, 10 Nov 2024 01:30:44 +0000
Message-ID: <350091.rc1835558506@nixpkgs.nixlore.dev>
In-Reply-To: <350091.rc1834893464@nixpkgs.nixlore.dev>
References: <350091@nixpkgs.nixlore.dev> <350091.rc1834893464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350091#discussion_r1835558506
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -695,3 +708,6 @@ buildPythonPackage rec {
>      broken = builtins.any trivial.id (builtins.attrValues brokenConditions);
>    };
>  }
> +// lib.optionalAttrs vulkanSupport {
> +  VULKAN_SDK = shaderc.bin;

Same here.
