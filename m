From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 01:49:05 +0000
Message-ID: <378966.rc1951862766@nixpkgs.nixlore.dev>
In-Reply-To: <378966.patch.4d68e0da82ce@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.patch.4d68e0da82ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1951862766
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-alertmanager.nix b/nixos/tests/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,190 @@
> [...]
> +              }
> +              ''
> +                import asyncio
> +
> +                from nio import (
> +                    AsyncClient,
> +                )
> +

uber nit, feel free to ignore: formatting seems a little verbose here. Perhaps tighten it up?

```suggestion
                import asyncio
                from nio import AsyncClient
```
