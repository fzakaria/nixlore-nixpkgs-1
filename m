From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 10:48:04 +0000
Message-ID: <378966.rc1952410619@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1951862766@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1951862766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1952410619
X-GitHub-Login: Erethon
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

This is copy-pasted from the `mjolnir` module test, running the script against https://github.com/psf/black doesn't change this particular line so I'm not sure if there's another formatter that does this. Personally I strive to keep things as uniform to other modules as possible, so I'll skip this recommendation.
