From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/monado: install monado-vulkan-layers
Date: Wed, 03 Jul 2024 15:09:52 +0000
Message-ID: <301044.rc1664360432@nixpkgs.nixlore.dev>
In-Reply-To: <301044.patch.0642aa2f5374@nixpkgs.nixlore.dev>
References: <301044@nixpkgs.nixlore.dev> <301044.patch.0642aa2f5374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301044#discussion_r1664360432
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -15,6 +15,10 @@ in
>  
>      package = mkPackageOption pkgs "monado" { };
>  
> +    layersPackage = mkPackageOption pkgs "monado-vulkan-layers" {};
> +
> +    hardwarePackage = mkPackageOption pkgs "xr-hardware" {};

Should we allow users to set `null` to disable either of these?
