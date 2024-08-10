From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/services/mail: add protonmail-bridge service
Date: Sat, 10 Aug 2024 21:41:12 +0000
Message-ID: <332593.rc1712747457@nixpkgs.nixlore.dev>
In-Reply-To: <332593.patch.45b7c17ba58f@nixpkgs.nixlore.dev>
References: <332593@nixpkgs.nixlore.dev> <332593.patch.45b7c17ba58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332593#discussion_r1712747457
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/protonmail-bridge.nix b/nixos/modules/services/mail/protonmail-bridge.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ...
> +}:
> +
> +let
> +  cfg = config.services.protonmail-bridge;
> +in
> +{
> +

Please pass this new files through `nixfmt-rfc-style`. Remove trailing blank lines too.
