From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmonad: add new option enableHardening
Date: Fri, 03 Jan 2025 19:43:34 +0000
Message-ID: <370437.rc1902109063@nixpkgs.nixlore.dev>
In-Reply-To: <370437.patch.37e662466709@nixpkgs.nixlore.dev>
References: <370437@nixpkgs.nixlore.dev> <370437.patch.37e662466709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370437#discussion_r1902109063
X-GitHub-Login: jian-lin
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

Do you think enabling hardening is a good idea even if hardening may make some shell commands fail?
