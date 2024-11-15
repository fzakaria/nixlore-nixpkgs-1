From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pycardano: 0.11.1 -> 0.12.0
Date: Fri, 15 Nov 2024 12:43:03 +0000
Message-ID: <352776.rc1843706815@nixpkgs.nixlore.dev>
In-Reply-To: <352776.patch.ba113f1827af@nixpkgs.nixlore.dev>
References: <352776@nixpkgs.nixlore.dev> <352776.patch.ba113f1827af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352776#discussion_r1843706815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycardano/default.nix b/pkgs/development/python-modules/pycardano/default.nix
> @@ -55,16 +58,17 @@ buildPythonPackage rec {
> [...]
>      pprintpp
>      pynacl
> +    requests
>      setuptools
>      typeguard
>      websocket-client
> +    websockets
>    ];

```suggestion

  nativeCheckInputs = [
    pytestCheckHook
  ];

```
