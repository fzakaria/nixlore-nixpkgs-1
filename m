From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Wed, 25 Oct 2023 07:35:32 +0000
Message-ID: <263295.rc1371284710@nixpkgs.nixlore.dev>
In-Reply-To: <263295.patch.3080344bf32a@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev> <263295.patch.3080344bf32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#discussion_r1371284710
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -48,7 +48,7 @@ with lib;
>    # Enable plymouth
>    boot.plymouth.enable = true;
>  
> -  environment.defaultPackages = with pkgs; [
> +  environment.systemPackages = with pkgs; [

I don't know whether there are any weird effects of using this instead.
