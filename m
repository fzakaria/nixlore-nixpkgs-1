From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/vaultwarden-litestream: init
Date: Wed, 18 Mar 2026 23:14:09 +0000
Message-ID: <421944.rc2956763253@nixpkgs.nixlore.dev>
In-Reply-To: <421944.rc2233240431@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev> <421944.rc2233240431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944#discussion_r2956763253
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1543,6 +1543,7 @@ in
>    vault-dev = runTest ./vault-dev.nix;
>    vault-postgresql = runTest ./vault-postgresql.nix;
>    vaultwarden = discoverTests (import ./vaultwarden.nix);
> +  vaultwarden-litestream = handleTest ./vaultwarden-litestream.nix { };

Thank you. Done.
