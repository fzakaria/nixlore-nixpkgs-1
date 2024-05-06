From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprnotify: init at version 0.6.2
Date: Mon, 06 May 2024 14:19:35 +0000
Message-ID: <309568.rc1591085191@nixpkgs.nixlore.dev>
In-Reply-To: <309568.rc1591063796@nixpkgs.nixlore.dev>
References: <309568@nixpkgs.nixlore.dev> <309568.rc1591063796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309568#discussion_r1591085191
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5592,6 +5592,8 @@ with pkgs;
>  
>    hyprshade = python311Packages.callPackage ../applications/window-managers/hyprwm/hyprshade { };
>  
> +  hyprnotify = callPackage ../by-name/hy/hyprnotify/package.nix { };

I was unaware that change had been made... Interesting...
