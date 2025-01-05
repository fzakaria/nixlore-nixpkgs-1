From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmonad: add new option enableHardening
Date: Sun, 05 Jan 2025 10:38:53 +0000
Message-ID: <370437.rc1903242954@nixpkgs.nixlore.dev>
In-Reply-To: <370437.rc1902109063@nixpkgs.nixlore.dev>
References: <370437@nixpkgs.nixlore.dev> <370437.rc1902109063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370437#discussion_r1903242954
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/kmonad.nix b/nixos/modules/services/hardware/kmonad.nix
> @@ -41,6 +41,19 @@ let
>            '';
>          };
>  
> +        enableHardening = lib.mkOption {
> +          type = lib.types.bool;
> +          default = true;

I think it makes sense to have these options by default. For people that want to use `cmd-button`, they can disable this and add the options that are compatible with their macros themselves. 

I will test it on my system and come back to you.
