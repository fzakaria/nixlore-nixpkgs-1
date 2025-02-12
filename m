From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 15:23:38 +0000
Message-ID: <378966.rc1952875304@nixpkgs.nixlore.dev>
In-Reply-To: <378966.patch.4d68e0da82ce@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.patch.4d68e0da82ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1952875304
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-alertmanager.nix b/nixos/tests/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,150 @@
> [...]
> +                -p alertmanager-password \
> +                --admin \
> +                --shared-secret supersecret-registration \
> +                http://localhost:8448
> +            '')
> +            # This is needed to solve a chicken and egg
> +            # problem. Matrix-alertmanager expects a token for authentication,
> +            # but a token is create after the user has been registered. This

Nit: "is created"
