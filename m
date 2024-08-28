From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.pyopencl: 2024.2.6 -> 2024.2.7
Date: Wed, 28 Aug 2024 07:34:39 +0000
Message-ID: <337876.rc1734146171@nixpkgs.nixlore.dev>
In-Reply-To: <337876.rc1734139454@nixpkgs.nixlore.dev>
References: <337876@nixpkgs.nixlore.dev> <337876.rc1734139454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337876#discussion_r1734146171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
> @@ -60,32 +64,29 @@ buildPythonPackage rec {
> [...]
> -    six
>    ];
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
>    preBuild = ''
>      export HOME=$(mktemp -d)
> -    rm -rf pyopencl

It also explains the error you receive
