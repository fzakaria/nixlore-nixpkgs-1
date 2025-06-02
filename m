From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Mon, 02 Jun 2025 07:26:09 +0000
Message-ID: <411771.rc2120287940@nixpkgs.nixlore.dev>
In-Reply-To: <411771.rc2119553131@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.rc2119553131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2120287940
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/perses.nix b/nixos/modules/services/monitoring/perses.nix
> @@ -0,0 +1,122 @@
> [...]
> +  pkgs,
> +  lib,
> +  config,
> +  options,
> +  ...
> +}:
> +
> +with lib;

Done.
