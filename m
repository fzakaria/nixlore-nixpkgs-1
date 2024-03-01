From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photonvision: init at 2024.2.3
Date: Fri, 01 Mar 2024 10:55:01 +0000
Message-ID: <286685.rc1508826803@nixpkgs.nixlore.dev>
In-Reply-To: <286685.patch.3609e216a438@nixpkgs.nixlore.dev>
References: <286685@nixpkgs.nixlore.dev> <286685.patch.3609e216a438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286685#discussion_r1508826803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/photonvision.nix b/nixos/modules/services/video/photonvision.nix
> @@ -0,0 +1,69 @@
> [...]
> +  cfg = config.services.photonvision;
> +in
> +{
> +  options = {
> +    services.photonvision = {
> +      enable = lib.mkEnableOption (lib.mdDoc "Enable PhotonVision");
> +
> +      package = lib.mkOption {

Please use mkPackageOption
