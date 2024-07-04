From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Thu, 04 Jul 2024 13:30:00 +0000
Message-ID: <316975.rc1665717301@nixpkgs.nixlore.dev>
In-Reply-To: <316975.rc1661524758@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.rc1661524758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1665717301
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,170 @@
> [...]
> +{
> +  options = {
> +    services.wivrn = {
> +      enable = mkEnableOption "WiVRn, an OpenXR streaming application";
> +
> +      package = mkPackageOption pkgs "wivrn" { };
> +
> +      openFirewall = mkEnableOption "the default ports in the firewall for the WiVRn server";

This appears to be true. Do you have a link to the documentation explaining why this is the case, because that doesn't make sense to me.
