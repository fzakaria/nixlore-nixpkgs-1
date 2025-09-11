From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Thu, 11 Sep 2025 18:43:26 +0000
Message-ID: <396595.rc2342039687@nixpkgs.nixlore.dev>
In-Reply-To: <396595.patch.a3c9221d642d@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev> <396595.patch.a3c9221d642d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#discussion_r2342039687
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -113,6 +113,23 @@ let
>        '';
>      };
>  
> +    allowUnfreePackages = lib.mkOption {

to be consistent with the rest of the file, drop the lib.
