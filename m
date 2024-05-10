From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Fri, 10 May 2024 03:02:36 +0000
Message-ID: <305316.rc1596197516@nixpkgs.nixlore.dev>
In-Reply-To: <305316.rc1595119897@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev> <305316.rc1595119897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#discussion_r1596197516
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
> @@ -63,17 +53,14 @@ in
> [...]
> -    environment.shells =
> -      [ "/run/current-system/sw/bin/xonsh"
> -        "${cfg.package}/bin/xonsh"
> -      ];
> -
> +    environment.shells = [
> +      "/run/current-system/sw/bin/xonsh"
> +      "${cfg.package}/bin/xonsh"

Nice. I will look at this.
