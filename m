From: "mzacho" <mzacho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/services/mail: add protonmail-bridge service
Date: Sun, 11 Aug 2024 10:19:59 +0000
Message-ID: <332593.rc1712955612@nixpkgs.nixlore.dev>
In-Reply-To: <332593.rc1712747457@nixpkgs.nixlore.dev>
References: <332593@nixpkgs.nixlore.dev> <332593.rc1712747457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332593#discussion_r1712955612
X-GitHub-Login: mzacho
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

The file was already formatted though, are there any syntax conventions you guys follow that's not enforced by the formatter? e.g. trailing blank lines
