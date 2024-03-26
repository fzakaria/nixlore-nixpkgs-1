From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Tue, 26 Mar 2024 13:11:51 +0000
Message-ID: <296361.rc1539200108@nixpkgs.nixlore.dev>
In-Reply-To: <296361.rc1538167095@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.rc1538167095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1539200108
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/workout-tracker.nix b/nixos/modules/services/misc/workout-tracker.nix
> @@ -0,0 +1,123 @@
> [...]
> +          Secrets like `WT_JWT_ENCRYPTION_KEY` may be passed to the service without adding them
> +          to the world-readable Nix store.
> +        '';
> +      };
> +
> +      settings = lib.mkOption {
> +        type = lib.types.submodule {
> +          freeformType =

not sure what you mean by this. If you mean formatting, I'm using `nixfmt-rfc-style` which formats vertical space on its own.
