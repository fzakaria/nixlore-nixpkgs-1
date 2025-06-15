From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests: 2.32.3 -> 2.32.4
Date: Sun, 15 Jun 2025 11:50:32 +0000
Message-ID: <416500.rc2147680200@nixpkgs.nixlore.dev>
In-Reply-To: <416500.patch.627d42acfb6a@nixpkgs.nixlore.dev>
References: <416500@nixpkgs.nixlore.dev> <416500.patch.627d42acfb6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416500#discussion_r2147680200
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
> @@ -17,25 +18,25 @@
>  
>  buildPythonPackage rec {
>    pname = "requests";
> -  version = "2.32.3";
> -  format = "setuptools";
> +  version = "2.32.4";
> +  pyproject = true;
> +  build-system = [ setuptools ];

This belongs below `patches`.
