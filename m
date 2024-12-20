From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgs, nixos)/unl0kr - update to accomodate upstream changes
Date: Fri, 20 Dec 2024 22:42:39 +0000
Message-ID: <362825.rc1894476100@nixpkgs.nixlore.dev>
In-Reply-To: <362825.rc1894451391@nixpkgs.nixlore.dev>
References: <362825@nixpkgs.nixlore.dev> <362825.rc1894451391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362825#discussion_r1894476100
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -15,31 +15,40 @@ in
> [...]
>      allowVendorDrivers = lib.mkEnableOption "load optional drivers" // {
>        description = ''Whether to load additional drivers for certain vendors (I.E: Wacom, Intel, etc.)'';
>      };
>  
> +    useUpstreamPasswordAgent = lib.mkEnableOption "use unl0kr's own password agent" // {
> +      description = ''By enabling this, unl0kr will instead be invoked by a bespoke agent written in C instead of a shell script.'';
> +    };
> +

Sure
