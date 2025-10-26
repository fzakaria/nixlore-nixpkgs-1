From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-stringmatching: fixes
Date: Sun, 26 Oct 2025 03:18:47 +0000
Message-ID: <403716.rc2463174752@nixpkgs.nixlore.dev>
In-Reply-To: <403716.patch.840a221d30ad@nixpkgs.nixlore.dev>
References: <403716@nixpkgs.nixlore.dev> <403716.patch.840a221d30ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403716#discussion_r2463174752
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-stringmatching/default.nix b/pkgs/development/python-modules/py-stringmatching/default.nix
> @@ -1,30 +1,40 @@
> [...]
> +    setuptools
> +    cython
> +  ];
>  
> -  propagatedBuildInputs = [
> -    numpy
> +  dependencies = [
> +    numpy_1

This is not allowed: https://nixos.org/manual/nixpkgs/stable/#contributing
fixed in #455705
