From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sillytavern: add it
Date: Thu, 26 Jun 2025 17:37:56 +0000
Message-ID: <418452.rc2169566651@nixpkgs.nixlore.dev>
In-Reply-To: <418452.patch.f0303c62efbe@nixpkgs.nixlore.dev>
References: <418452@nixpkgs.nixlore.dev> <418452.patch.f0303c62efbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418452#discussion_r2169566651
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
> @@ -0,0 +1,134 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +
> +let
> +  cfg = config.services.sillytavern;
> +  defaultUser = "sillytavern";
> +  defaultGroup = "sillytavern";

these should be inlined, same reasoning as in #277994
