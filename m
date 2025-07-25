From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/vaultwarden-litestream: init
Date: Fri, 25 Jul 2025 21:25:55 +0000
Message-ID: <421944.rc2232035471@nixpkgs.nixlore.dev>
In-Reply-To: <421944.rc2182062113@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev> <421944.rc2182062113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944#discussion_r2232035471
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden-litestream.nix b/nixos/tests/vaultwarden-litestream.nix
> @@ -0,0 +1,181 @@
> [...]
> +
> +    testScript = ''
> +      import json
> +      import time
> +
> +      machine.start()
> +      
> +      # Wait for services to start

revised throughout
