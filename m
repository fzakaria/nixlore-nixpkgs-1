From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: fix darwin build
Date: Fri, 23 Aug 2024 15:52:03 +0000
Message-ID: <336786.rc1729185906@nixpkgs.nixlore.dev>
In-Reply-To: <336786.rc1729157846@nixpkgs.nixlore.dev>
References: <336786@nixpkgs.nixlore.dev> <336786.rc1729157846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336786#discussion_r1729185906
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
> @@ -26,6 +26,10 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> +  build-system = [
> +    python3Packages.setuptools
> +  ];
> +
>    nativeCheckInputs = [
>      python3Packages.pytestCheckHook
>      python3Packages.setuptools

@onny we don't, thanks for that
