From: "ivarmedi" <ivarmedi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emulationstation-de: init at 2.2.1
Date: Sat, 25 Nov 2023 15:41:19 +0000
Message-ID: <269223.rc1405143902@nixpkgs.nixlore.dev>
In-Reply-To: <269223.rc1404506388@nixpkgs.nixlore.dev>
References: <269223@nixpkgs.nixlore.dev> <269223.rc1404506388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269223#discussion_r1405143902
X-GitHub-Login: ivarmedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2670,6 +2670,8 @@ with pkgs;
>  
>    emulationstation = callPackage ../applications/emulators/emulationstation { };
>  
> +  emulationstation-de = callPackage ../applications/emulators/emulationstation-de { };
> +

Thank you for the link, not sure how I missed that!
