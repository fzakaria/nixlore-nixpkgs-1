From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torch-xla: init at 2.1.0
Date: Mon, 05 Feb 2024 02:06:32 +0000
Message-ID: <286340.rc1477574705@nixpkgs.nixlore.dev>
In-Reply-To: <286340.patch.84b7ff814f96@nixpkgs.nixlore.dev>
References: <286340@nixpkgs.nixlore.dev> <286340.patch.84b7ff814f96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286340#discussion_r1477574705
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-xla/default.nix b/pkgs/development/python-modules/torch-xla/default.nix
> @@ -0,0 +1,238 @@
> [...]
> +}:
> +
> +let
> +  pname = "torch-xla";
> +  version = "2.1.0";
> +
> +  meta = with lib; {
> +    description = "PyTorch/XLA is a Python package that uses the XLA deep learning compiler to connect the PyTorch deep learning framework and Cloud TPUs.";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
