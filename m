From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: init
Date: Thu, 10 Oct 2024 23:11:52 +0000
Message-ID: <347805.rc1796203729@nixpkgs.nixlore.dev>
In-Reply-To: <347805.rc1796192837@nixpkgs.nixlore.dev>
References: <347805@nixpkgs.nixlore.dev> <347805.rc1796192837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347805#discussion_r1796203729
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
> @@ -0,0 +1,159 @@
> [...]
> +in
> +{
> +  options.services.zapret = {
> +    enable = lib.mkEnableOption "Enable Zapret DPI bypass service.";
> +    package = lib.mkPackageOption pkgs "zapret" { };
> +    params = lib.mkOption {
> +      default = null;
> +      type = with lib.types; listOf str;

Yeah, I've already fixed that after full local testing. Weird that you don't see that.
