From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: Add option for group name
Date: Thu, 28 Nov 2024 21:39:37 +0000
Message-ID: <296832.rc1862705101@nixpkgs.nixlore.dev>
In-Reply-To: <296832.rc1582400596@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev> <296832.rc1582400596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832#discussion_r1862705101
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgphoto2/default.nix b/pkgs/development/libraries/libgphoto2/default.nix
> @@ -14,7 +15,10 @@
>  , libxml2
>  , gd
>  }:
> -
> +let
> +  inherit (nixos {}) options;
> +  group = options.programs.gphoto2.group.value;

How's the current solution?
