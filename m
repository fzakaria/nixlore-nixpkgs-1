From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pycardano: 0.11.1 -> 0.12.0
Date: Fri, 15 Nov 2024 12:42:29 +0000
Message-ID: <352776.rc1843706189@nixpkgs.nixlore.dev>
In-Reply-To: <352776.patch.dae7727262e6@nixpkgs.nixlore.dev>
References: <352776@nixpkgs.nixlore.dev> <352776.patch.dae7727262e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352776#discussion_r1843706189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ogmios/default.nix b/pkgs/development/python-modules/ogmios/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cachetools
> +    cardano-tools
> +    coloredlogs
> +    orjson
> +    pydantic
> +    websockets
> +  ];
> +

```suggestion

  nativeCheckInputs = [
    pytestCheckHook
  ];

```
