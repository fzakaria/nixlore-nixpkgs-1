From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add multiple GPIO related packages by @joan2937
Date: Thu, 12 Jun 2025 23:40:20 +0000
Message-ID: <352308.rc2143828701@nixpkgs.nixlore.dev>
In-Reply-To: <352308.patch.201c4b07578e@nixpkgs.nixlore.dev>
References: <352308@nixpkgs.nixlore.dev> <352308.patch.201c4b07578e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352308#discussion_r2143828701
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lg/lgpio/package.nix b/pkgs/by-name/lg/lgpio/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  swig,
> +  # If we build the python packages, these two are not null
> +  buildPythonPackage ? null,
> +  lgpioWithoutPython ? null,
> +  # When building a python Packages, this specifies the python subproject
> +  pyProject ? "",

It would be nice to document the options.
