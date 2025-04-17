From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add suppressNvidiaDriverAssertion option
Date: Thu, 17 Apr 2025 19:28:36 +0000
Message-ID: <398993.rc2049527542@nixpkgs.nixlore.dev>
In-Reply-To: <398993.rc2049274186@nixpkgs.nixlore.dev>
References: <398993@nixpkgs.nixlore.dev> <398993.rc2049274186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398993#discussion_r2049527542
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -50,6 +50,15 @@
>            '';
>          };
>  
> +        suppressNvidiaDriverAssertion = lib.mkOption {
> +          default = false;

Oh, right. Didn't realize... I'll take advantage when creating another PR that involves nvidia-ctk to update it.
