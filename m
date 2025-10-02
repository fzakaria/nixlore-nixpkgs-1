From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Thu, 02 Oct 2025 11:41:34 +0000
Message-ID: <411771.rc2398472067@nixpkgs.nixlore.dev>
In-Reply-To: <411771.rc2384061563@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.rc2384061563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2398472067
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/perses.nix b/nixos/modules/services/monitoring/perses.nix
> @@ -0,0 +1,105 @@
> [...]
> +    mkIf
> +    types
> +    ;
> +
> +  cfg = config.services.perses;
> +
> +  settingsFormat = pkgs.formats.yaml { };
> +  configFile = settingsFormat.generate "config.yaml" cfg.settings;

Done
