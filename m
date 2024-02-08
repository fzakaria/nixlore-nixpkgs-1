From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Thu, 08 Feb 2024 14:45:40 +0000
Message-ID: <286948.rc1483093125@nixpkgs.nixlore.dev>
In-Reply-To: <286948.rc1482961160@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev> <286948.rc1482961160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#discussion_r1483093125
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

must be something weird with pytest and subprocess then?
