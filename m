From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add default.nix for nemodex-usb-flasher
Date: Sat, 01 Mar 2025 21:29:31 +0000
Message-ID: <365124.rc1976494465@nixpkgs.nixlore.dev>
In-Reply-To: <365124.patch.7021da4afe8a@nixpkgs.nixlore.dev>
References: <365124@nixpkgs.nixlore.dev> <365124.patch.7021da4afe8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365124#discussion_r1976494465
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10359,6 +10359,8 @@ with pkgs;
>      };
>  
>    ndi = callPackage ../development/libraries/ndi { };
> +  
> +  nemodex-usb-flasher = callPackage ../pkgs/nemodex-usb-flasher {};

Do not modify this file. Putting your definition in by-name handles it automatically.
