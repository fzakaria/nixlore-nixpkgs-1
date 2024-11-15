From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pycardano: 0.11.1 -> 0.12.0
Date: Fri, 15 Nov 2024 19:28:51 +0000
Message-ID: <352776.rc1844359384@nixpkgs.nixlore.dev>
In-Reply-To: <352776.rc1843706189@nixpkgs.nixlore.dev>
References: <352776@nixpkgs.nixlore.dev> <352776.rc1843706189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352776#discussion_r1844359384
X-GitHub-Login: t4ccer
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

And this one is tricky
- ogmios' tests depend on pycardano https://gitlab.com/viperscience/ogmios-python/-/blob/6cb1b913d72f8c3da4eb72824354c50420f0ec14/pyproject.toml#L39
- pycardano depends on ogmios https://github.com/Python-Cardano/pycardano/blob/main/pyproject.toml#L38

I don't know how that's supposed to work so I'll skip that
