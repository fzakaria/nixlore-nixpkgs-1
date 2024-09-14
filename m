From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles/minimal: set fonts.enableDefaultPackages which was previously set by environment.noXLibs
Date: Sat, 14 Sep 2024 19:59:11 +0000
Message-ID: <341734.rc1759800182@nixpkgs.nixlore.dev>
In-Reply-To: <341734.rc1759720057@nixpkgs.nixlore.dev>
References: <341734@nixpkgs.nixlore.dev> <341734.rc1759720057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341734#discussion_r1759800182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
> @@ -21,6 +21,8 @@ with lib;
>  
>    environment.stub-ld.enable = false;
>  
> +  fonts.fontconfig.enable = false;

I don't know how to do this. Looking at the module there seems to be no way to remove the fonts https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/config/fonts/fontconfig.nix#L287-L357
