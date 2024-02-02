From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/opsdroid: init
Date: Fri, 02 Feb 2024 08:16:29 +0000
Message-ID: <274848.rc1475710748@nixpkgs.nixlore.dev>
In-Reply-To: <274848.patch.f7757f3ab462@nixpkgs.nixlore.dev>
References: <274848@nixpkgs.nixlore.dev> <274848.patch.f7757f3ab462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274848#discussion_r1475710748
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-middlewares/default.nix b/pkgs/development/python-modules/aiohttp-middlewares/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    yarl
> +  ];
> +
> +  pythonImportsCheck = [ "aiohttp_middlewares" ];
> +
> +  meta = with lib; {
> +    description = "Collection of useful middlewares for aiohttp applications";
> +    homepage = "https://pypi.org/project/aiohttp-middlewares/";

```suggestion
    homepage = "https://pypi.org/project/aiohttp-middlewares/";
    changelog = "https://github.com/playpauseandstop/aiohttp-middlewares/releases/tag/v${version}"
```
