From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marimo: 0.9.1 -> 0.9.9
Date: Tue, 15 Oct 2024 09:22:21 +0000
Message-ID: <348012.rc1800784087@nixpkgs.nixlore.dev>
In-Reply-To: <348012.patch.99c5c62f3959@nixpkgs.nixlore.dev>
References: <348012@nixpkgs.nixlore.dev> <348012.patch.99c5c62f3959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348012#discussion_r1800784087
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
> @@ -45,20 +49,19 @@ buildPythonPackage rec {
> [...]
>      starlette
>      tomlkit
>      uvicorn
>      websockets
> -    pyyaml
>    ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];

If the tests are exclude then an option would be to use the source from GitHub. Persuade upstream to include the tests in PyPI releases usually takes some time.
