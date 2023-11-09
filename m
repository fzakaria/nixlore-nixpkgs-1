From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-panel: unstable-2023-09-22 -> unstable-2023-11-13
Date: Thu, 09 Nov 2023 17:20:24 +0000
Message-ID: <266378.rc1388329707@nixpkgs.nixlore.dev>
In-Reply-To: <266378.rc1388307730@nixpkgs.nixlore.dev>
References: <266378@nixpkgs.nixlore.dev> <266378.rc1388307730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266378#discussion_r1388329707
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30953,8 +30953,6 @@ with pkgs;
>  
>    cosmic-applets = callPackage ../applications/window-managers/cosmic/applets { };
>  
> -  cosmic-panel = callPackage ../applications/window-managers/cosmic/panel { };

Fixed that
