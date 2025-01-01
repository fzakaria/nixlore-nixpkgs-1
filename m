From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grav: init at 1.7.48 (also add service module)
Date: Wed, 01 Jan 2025 22:40:42 +0000
Message-ID: <361808.rc1900471421@nixpkgs.nixlore.dev>
In-Reply-To: <361808.rc1900110708@nixpkgs.nixlore.dev>
References: <361808@nixpkgs.nixlore.dev> <361808.rc1900110708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361808#discussion_r1900471421
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grav.nix b/nixos/modules/services/web-apps/grav.nix
> @@ -0,0 +1,330 @@
> [...]
> +  '';
> +
> +  systemSettingsYaml = yamlFormat.generate "grav-settings.yaml" cfg.systemSettings;
> +
> +in
> +{
> +  options.services.grav = {
> +    enable = mkEnableOption "grav";

Added now.
