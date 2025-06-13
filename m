From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: add option to control restart on config changes
Date: Fri, 13 Jun 2025 15:05:53 +0000
Message-ID: <415402.rc2145297364@nixpkgs.nixlore.dev>
In-Reply-To: <415402.patch.797398b98cba@nixpkgs.nixlore.dev>
References: <415402@nixpkgs.nixlore.dev> <415402.patch.797398b98cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415402#discussion_r2145297364
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/asterisk.nix b/nixos/modules/services/networking/asterisk.nix
> @@ -17,44 +17,54 @@ let
> [...]
> -        astagidir => /var/lib/asterisk/agi-bin
> -        astspooldir => /var/spool/asterisk
> -        astrundir => /run/asterisk
> -        astlogdir => /var/log/asterisk
> -        astsbindir => ${cfg.package}/sbin
> -        ${cfg.extraConfig}
> -      '';
> +    lib.mapAttrs

Don't quite understand this. It previously didn't work? Please separate this change into another commit with explanation in the commit message.
