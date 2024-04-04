From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Thu, 04 Apr 2024 16:59:11 +0000
Message-ID: <300917.rc1552086032@nixpkgs.nixlore.dev>
In-Reply-To: <300917.rc1552080966@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.rc1552080966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1552086032
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/crabfit.nix b/nixos/modules/services/web-apps/crabfit.nix
> @@ -0,0 +1,171 @@
> [...]
> +  cfg = config.services.crabfit;
> +in
> +
> +{
> +  options.services.crabfit = {
> +    enable = mkEnableOption "Crab Fit, a meeting scheduler based on peoples' availability";
> +
> +    frontend = {

`finalDrv` is a read-only option
