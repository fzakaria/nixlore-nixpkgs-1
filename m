From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/amazon: introduce
Date: Tue, 08 Apr 2025 07:39:51 +0000
Message-ID: <346940.rc2032590304@nixpkgs.nixlore.dev>
In-Reply-To: <346940.rc2030968983@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev> <346940.rc2030968983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940#discussion_r2032590304
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/amazon.nix b/nixos/modules/image/amazon.nix
> @@ -0,0 +1,125 @@
> [...]
> +        default = if pkgs.hostPlatform.isAarch64 then "uefi" else "uefi-preferred";
> +      };
> +    };
> +
> +  };
> +
> +  config = {
> +    boot.loader.grub = {

You did resolve without changing the default. Did you decide it's a bad idea after all?
