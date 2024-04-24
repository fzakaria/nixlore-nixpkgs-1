From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/simplesamlphp: init
Date: Wed, 24 Apr 2024 19:34:05 +0000
Message-ID: <305981.rc1578417833@nixpkgs.nixlore.dev>
In-Reply-To: <305981.rc1578355929@nixpkgs.nixlore.dev>
References: <305981@nixpkgs.nixlore.dev> <305981.rc1578355929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305981#discussion_r1578417833
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,85 @@ rec {
>  
>    };
>  
> +  # Format for defining configuration of some PHP services, that use "config.php" approach.
> +  php = {finalVariable}: let

I probably can make separate PR, but I'm not sure if I can merge it from separate PR to this and Filesender properly. I will try.
