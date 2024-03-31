From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{xdis,uncompyle6}: bump to latest to support python 3.12
Date: Sun, 31 Mar 2024 11:03:28 +0000
Message-ID: <299654.rc1545613848@nixpkgs.nixlore.dev>
In-Reply-To: <299654.patch.5d32909cad0e@nixpkgs.nixlore.dev>
References: <299654@nixpkgs.nixlore.dev> <299654.patch.5d32909cad0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299654#discussion_r1545613848
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
> @@ -43,15 +36,19 @@ buildPythonPackage rec {
> [...]
> +    #   /build/source/test_unit/test_disasm.py
>      "test_unit/test_disasm.py"
> +
> +    # Doesn't run on non-2.7 but has global-level mis-import
> +    "test_unit/test_dis27.py"
>    ];
>  
> +

duplicate new line
