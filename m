From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Mon, 12 Feb 2024 20:53:36 +0000
Message-ID: <286948.rc1486759333@nixpkgs.nixlore.dev>
In-Reply-To: <286948.patch.5a0488839d1d@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev> <286948.patch.5a0488839d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#discussion_r1486759333
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -89,6 +89,8 @@ buildPythonPackage rec {
>      "testKde3"
>      "testKde5"
>      "testKde6"
> +    # Invokes python manually in a subprocess, which does not have the correct dependencies

@samuela I don't think figuring out upstream's subprocess/pythonpath pollution issues is a necessity for us. Shall we let this through?
