From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Thu, 08 Feb 2024 13:49:53 +0000
Message-ID: <286948.rc1483006169@nixpkgs.nixlore.dev>
In-Reply-To: <286948.rc1482961160@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev> <286948.rc1482961160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#discussion_r1483006169
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -89,6 +89,8 @@ buildPythonPackage rec {
>      "testKde3"
>      "testKde5"
>      "testKde6"
> +    # Invokes python manually in a subprocess, which does not have the correct dependencies

However, I checked (by `print`ing) that [this python](https://github.com/google/jax/blob/jaxlib-v0.4.24/tests/logging_test.py#L72) was exactly the same as the one I was using in the `preCheck`.
