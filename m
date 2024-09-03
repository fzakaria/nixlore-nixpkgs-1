From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Tue, 03 Sep 2024 20:52:40 +0000
Message-ID: <323231.rc1742679416@nixpkgs.nixlore.dev>
In-Reply-To: <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1742679416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
> @@ -0,0 +1,75 @@
> [...]
> +            '')
> +          ];
> +
> +        settings = {
> +          inherit host port;
> +
> +          jwt_secret_key = "5f410f59a9a483f0cca46dcf4421576d88b8f554f49ecb6dde9cfeb6953e";
> +          session_store_key = "c62259847259136c87612993c3554543627df82172e6a13b0a45d884b719";

Can we use obvious snake oil secrets like all a's and b's
