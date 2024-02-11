From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Sun, 11 Feb 2024 20:42:41 +0000
Message-ID: <286948.rc1485661189@nixpkgs.nixlore.dev>
In-Reply-To: <286948.rc1482961160@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev> <286948.rc1482961160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#discussion_r1485661189
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -89,6 +89,8 @@ buildPythonPackage rec {
>      "testKde3"
>      "testKde5"
>      "testKde6"
> +    # Invokes python manually in a subprocess, which does not have the correct dependencies

nit: can we make this comment more specific? "does not have the correct dependencies" indicates to me that we should either identify the correct dependencies and use them, or specify what dependencies we are missing and why they can't be added
