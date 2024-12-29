From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] treewide/nixos: remove `with lib;` part 11
Date: Sun, 29 Dec 2024 22:37:14 +0000
Message-ID: <369234.rc1899202771@nixpkgs.nixlore.dev>
In-Reply-To: <369234.patch.40441aca1d6d@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev> <369234.patch.40441aca1d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234#discussion_r1899202771
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -60,7 +57,7 @@ let
>        exit $_status
>      '';
>  
> -  path = with pkgs; map getBin
> +  path = with pkgs; map lib.getBin

somehow I had to do this manually...
