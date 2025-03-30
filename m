From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/e-imzo: initialize module
Date: Sun, 30 Mar 2025 17:16:39 +0000
Message-ID: <393835.rc2020203996@nixpkgs.nixlore.dev>
In-Reply-To: <393835.rc2020151686@nixpkgs.nixlore.dev>
References: <393835@nixpkgs.nixlore.dev> <393835.rc2020151686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393835#discussion_r2020203996
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/e-imzo.nix b/nixos/modules/services/security/e-imzo.nix
> @@ -0,0 +1,39 @@
> +{ config, lib, pkgs, ... }:
> +let cfg = config.services.e-imzo;
> +in {
> +  options = with lib; {
> +    services.e-imzo = {
> +      enable = mkEnableOption "E-IMZO";
> +
> +      package = mkPackageOption pkgs "e-imzo" {

I'm terribly sorry, I assumed it from other modules.
