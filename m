From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photonvision: init at 2024.2.3
Date: Wed, 06 Mar 2024 12:32:16 +0000
Message-ID: <286685.rc1514390146@nixpkgs.nixlore.dev>
In-Reply-To: <286685.patch.3609e216a438@nixpkgs.nixlore.dev>
References: <286685@nixpkgs.nixlore.dev> <286685.patch.3609e216a438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286685#discussion_r1514390146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/photonvision.nix b/nixos/modules/services/video/photonvision.nix
> @@ -0,0 +1,64 @@
> [...]
> +  cfg = config.services.photonvision;
> +in
> +{
> +  options = {
> +    services.photonvision = {
> +      enable = lib.mkEnableOption (lib.mdDoc "Enable PhotonVision");
> +
> +      package = lib.mkPackageOption pkgs "PhotonVision" { default = [ "photonvision" ]; };

```suggestion
      package = lib.mkPackageOption pkgs "photonvision" { };
```

This should be enough
