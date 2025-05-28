From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: allow to provide CSV files
Date: Wed, 28 May 2025 13:58:09 +0000
Message-ID: <401840.rc2111996370@nixpkgs.nixlore.dev>
In-Reply-To: <401840.rc2111980868@nixpkgs.nixlore.dev>
References: <401840@nixpkgs.nixlore.dev> <401840.rc2111980868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401840#discussion_r2111996370
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -98,6 +110,15 @@
>            '';
>          };
>  
> +        suppress-nvidia-driver-assertion = lib.mkOption {

Oof! Sorry for that and thanks for catching it!
