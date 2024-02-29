From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubico-authenticator: rename yubioath-flutter
Date: Thu, 29 Feb 2024 02:05:34 +0000
Message-ID: <291584.rc1506906324@nixpkgs.nixlore.dev>
In-Reply-To: <291584.patch.e9294be0c413@nixpkgs.nixlore.dev>
References: <291584@nixpkgs.nixlore.dev> <291584.patch.e9294be0c413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291584#discussion_r1506906324
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25513,7 +25513,7 @@ with pkgs;
>  
>    yubihsm-shell = callPackage ../tools/security/yubihsm-shell { };
>  
> -  yubioath-flutter = callPackage ../applications/misc/yubioath-flutter { };
> +  yubico-authenticator = callPackage ../applications/misc/yubico-authenticator { };

Unfortunately CI isn't smart enough to know that this isn't a new package, and as such now requires moving it to `pkgs/by-name`
