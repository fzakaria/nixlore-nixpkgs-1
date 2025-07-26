From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/vaultwarden-litestream: init
Date: Sat, 26 Jul 2025 20:01:19 +0000
Message-ID: <421944.rc2233240431@nixpkgs.nixlore.dev>
In-Reply-To: <421944.patch.330812b2089c@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev> <421944.patch.330812b2089c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944#discussion_r2233240431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1543,6 +1543,7 @@ in
>    vault-dev = runTest ./vault-dev.nix;
>    vault-postgresql = runTest ./vault-postgresql.nix;
>    vaultwarden = discoverTests (import ./vaultwarden.nix);
> +  vaultwarden-litestream = handleTest ./vaultwarden-litestream.nix { };

https://github.com/NixOS/nixpkgs/issues/386873
