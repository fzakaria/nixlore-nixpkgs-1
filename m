From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.keras: 3.8.0 -> 3.9.0
Date: Wed, 05 Mar 2025 15:10:39 +0000
Message-ID: <387270.rc1981593446@nixpkgs.nixlore.dev>
In-Reply-To: <387270.patch.2de0c12f6751@nixpkgs.nixlore.dev>
References: <387270@nixpkgs.nixlore.dev> <387270.patch.2de0c12f6751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387270#discussion_r1981593446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -75,40 +78,28 @@ buildPythonPackage rec {
> [...]
>      torch
> +    writableTmpDirAsHomeHook
>    ];
>  
> -  preCheck = ''
> -    export HOME=$(mktemp -d)
> -  '';
> +  # pytestFlagsArray = [ "keras/src/export/onnx_test.py" ];

Left over?
