From: "ShadowApex" <ShadowApex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerstation: init at 0.4.2
Date: Tue, 24 Dec 2024 23:01:41 +0000
Message-ID: <367781.rc1896990844@nixpkgs.nixlore.dev>
In-Reply-To: <367781.rc1896428493@nixpkgs.nixlore.dev>
References: <367781@nixpkgs.nixlore.dev> <367781.rc1896428493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367781#discussion_r1896990844
X-GitHub-Login: ShadowApex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/powerstation.nix b/nixos/modules/services/hardware/powerstation.nix
> @@ -0,0 +1,35 @@
> [...]
> +let
> +  cfg = config.services.powerstation;
> +in
> +{
> +  options.services.powerstation = {
> +    enable = lib.mkEnableOption "PowerStation";
> +    package = lib.mkPackageOption pkgs "powerstation" { };
> +  };

I have opened a PR for the OpenGamepadUI derivation here: https://github.com/NixOS/nixpkgs/pull/368017
