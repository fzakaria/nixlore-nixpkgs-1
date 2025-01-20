From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Mon, 20 Jan 2025 09:59:19 +0000
Message-ID: <361759.rc1922123827@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1910342790@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1910342790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1922123827
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,86 @@
> [...]
> +  options = {
> +    services.glpiAgent = {
> +      enable = lib.mkEnableOption "GLPI Agent";
> +
> +      package = lib.mkPackageOption pkgs "glpi-agent" { };
> +
> +      settings = lib.mkOption {
> +        type = settingsType;

Yes, makes sense. Thanks.
