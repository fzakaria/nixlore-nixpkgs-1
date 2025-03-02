From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgscv: init package + module
Date: Sun, 02 Mar 2025 05:39:16 +0000
Message-ID: <386064.rc1976546172@nixpkgs.nixlore.dev>
In-Reply-To: <386064.rc1976498421@nixpkgs.nixlore.dev>
References: <386064@nixpkgs.nixlore.dev> <386064.rc1976498421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386064#discussion_r1976546172
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/pgscv.nix b/nixos/modules/services/monitoring/pgscv.nix
> @@ -0,0 +1,67 @@
> [...]
> +  cfg = config.services.pgscv;
> +
> +  settingsFormat = pkgs.formats.yaml { };
> +  configFile = settingsFormat.generate "config.yaml" cfg.settings;
> +in
> +{
> +  options.services.pgscv = {
> +    enable = mkEnableOption "pgSCV, a PostgreSQL ecosystem metrics collector";

Done.
