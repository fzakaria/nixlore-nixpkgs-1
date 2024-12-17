From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-guest: Add required kernel config
Date: Tue, 17 Dec 2024 16:42:30 +0000
Message-ID: <365698.rc1888862071@nixpkgs.nixlore.dev>
In-Reply-To: <365698.patch.ddf51624ffbf@nixpkgs.nixlore.dev>
References: <365698@nixpkgs.nixlore.dev> <365698.patch.ddf51624ffbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365698#discussion_r1888862071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
> @@ -57,6 +57,22 @@ in
>      boot.initrd.availableKernelModules = [ "mptspi" ];
>      boot.initrd.kernelModules = optionals pkgs.stdenv.hostPlatform.isx86 [ "vmw_pvscsi" ];
>  
> +    system.requiredKernelConfig =

Is there documentation we can link to verify those in the future?
