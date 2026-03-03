From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Tue, 03 Mar 2026 09:41:30 +0000
Message-ID: <411771.rc2877180168@nixpkgs.nixlore.dev>
In-Reply-To: <411771.rc2868597539@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.rc2868597539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2877180168
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/perses.nix b/nixos/modules/services/monitoring/perses.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +let
> +  inherit (lib)
> +    mkOption
> +    mkEnableOption
> +    mkPackageOption
> +    mkIf
> +    types

Done.
