From: "RGBCube" <RGBCube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-plus-icons: init at unstable-2023-11-30
Date: Thu, 30 Nov 2023 20:29:30 +0000
Message-ID: <271268.rc1411226521@nixpkgs.nixlore.dev>
In-Reply-To: <271268.rc1411212576@nixpkgs.nixlore.dev>
References: <271268@nixpkgs.nixlore.dev> <271268.rc1411212576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271268#discussion_r1411226521
X-GitHub-Login: RGBCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29389,6 +29389,8 @@ with pkgs;
>      inherit (plasma5Packages) breeze-icons;
>    };
>  
> +  gruvbox-plus-icons = callPackage ../data/icons/gruvbox-plus-icons { };

Like move the packages entirely? on it
