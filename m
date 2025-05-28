From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: allow to provide CSV files
Date: Wed, 28 May 2025 13:51:42 +0000
Message-ID: <401840.rc2111980868@nixpkgs.nixlore.dev>
In-Reply-To: <401840.patch.1948ad4bb5aa@nixpkgs.nixlore.dev>
References: <401840@nixpkgs.nixlore.dev> <401840.patch.1948ad4bb5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401840#discussion_r2111980868
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -98,6 +110,15 @@
>            '';
>          };
>  
> +        suppress-nvidia-driver-assertion = lib.mkOption {

AFAIU you dropped `mkRenamedOptionModule` but not the rename?
