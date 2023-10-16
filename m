From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virt-manager: init module (option 1)
Date: Mon, 16 Oct 2023 20:43:56 +0000
Message-ID: <261474.rc1361244296@nixpkgs.nixlore.dev>
In-Reply-To: <261474.rc1361230038@nixpkgs.nixlore.dev>
References: <261474@nixpkgs.nixlore.dev> <261474.rc1361230038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261474#discussion_r1361244296
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/virt-manager.nix b/nixos/modules/programs/virt-manager.nix
> @@ -0,0 +1,30 @@
> [...]
> +      type = lib.types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Enables virt-manager, an UI for managing virtual machines in libvirt.
> +      '';
> +    };
> +
> +    package = lib.mkOption {

`lib.mkPackageOptionMD` is an alias for `lib.mkPackageOption`, added

Edit - didn't notice your comment @Gerg-L lol
