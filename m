From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.torch: 2.6.0 -> 2.7.0
Date: Tue, 06 May 2025 20:39:29 +0000
Message-ID: <401807.rc2076246111@nixpkgs.nixlore.dev>
In-Reply-To: <401807.patch.0917e5dc3ad3@nixpkgs.nixlore.dev>
References: <401807@nixpkgs.nixlore.dev> <401807.patch.0917e5dc3ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401807#discussion_r2076246111
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -280,7 +291,7 @@ buildPythonPackage rec {
>        ./clang19-template-warning.patch
>        # fix invalid static cast in XNNPACK
>        # https://github.com/google/XNNPACK/issues/7489
> -      ./xnnpack-bfloat16.patch
> +      # ./xnnpack-bfloat16.patch

I think we should remove this whole comment block and the patch file to make this change final.
