From: "perstarkse" <perstarkse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epy: init at 2023.6.11
Date: Mon, 10 Jun 2024 17:35:16 +0000
Message-ID: <291516.rc1633613342@nixpkgs.nixlore.dev>
In-Reply-To: <291516.rc1615668836@nixpkgs.nixlore.dev>
References: <291516@nixpkgs.nixlore.dev> <291516.rc1615668836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291516#discussion_r1633613342
X-GitHub-Login: perstarkse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epy/package.nix b/pkgs/by-name/ep/epy/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "epy";
> +  version = "2023.6.11";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "epy_reader";

It's a bit confusing, the PyPI package is called epy-reader, but the source is downloadable under the name [epy_reader](https://pypi.org/project/epy-reader/#files).
