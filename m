From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added rofi-blocks package
Date: Thu, 30 Nov 2023 20:04:19 +0000
Message-ID: <269086.rc1411203669@nixpkgs.nixlore.dev>
In-Reply-To: <269086.patch.0e02d7abda2b@nixpkgs.nixlore.dev>
References: <269086@nixpkgs.nixlore.dev> <269086.patch.0e02d7abda2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269086#discussion_r1411203669
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33915,6 +33915,8 @@ with pkgs;
>  
>    rofi-top = callPackage ../applications/misc/rofi-top { };
>  
> +  rofi-blocks = callPackage ../applications/misc/rofi-blocks { };

Use the pkgs/by-name hierarchy.
