From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.pyopencl: 2024.2.6 -> 2024.2.7
Date: Wed, 28 Aug 2024 07:30:31 +0000
Message-ID: <337876.rc1734140636@nixpkgs.nixlore.dev>
In-Reply-To: <337876.patch.87b7cfadb37a@nixpkgs.nixlore.dev>
References: <337876@nixpkgs.nixlore.dev> <337876.patch.87b7cfadb37a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337876#discussion_r1734140636
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
> @@ -1,54 +1,58 @@
> [...]
> +
> +  # checks
> +  pytestCheckHook,
>  }:
>  
>  let
> -  os-specific-buildInputs = if stdenv.isDarwin then [ darwin.apple_sdk.frameworks.OpenCL ] else [ ocl-icd ];
> +  os-specific-buildInputs =

I'd put that in the same separate commit as well.
