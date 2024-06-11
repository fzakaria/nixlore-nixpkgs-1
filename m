From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/amdvlk: init module
Date: Tue, 11 Jun 2024 12:09:09 +0000
Message-ID: <318175.rc1634748583@nixpkgs.nixlore.dev>
In-Reply-To: <318175.rc1634731577@nixpkgs.nixlore.dev>
References: <318175@nixpkgs.nixlore.dev> <318175.rc1634731577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318175#discussion_r1634748583
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdvlk.nix b/nixos/modules/services/hardware/amdvlk.nix
> @@ -0,0 +1,61 @@
> [...]
> +    enable = lib.mkEnableOption "AMDVLK Vulkan driver";
> +
> +    package = lib.mkPackageOption pkgs "amdvlk" { };
> +
> +    supportExperimental.enable = lib.mkEnableOption "Experimental features support";
> +
> +    support32Bit.enable = lib.mkEnableOption "32-bit driver support";
> +    support32Bit.package = lib.mkPackageOption pkgs.driversi686Linux "amdvlk" { };

Fixed in https://github.com/NixOS/nixpkgs/pull/318175/commits/56123e0d5b87a743df1aa82e5ad462cfbaaaa1b7
