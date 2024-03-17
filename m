From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Sun, 17 Mar 2024 16:40:34 +0000
Message-ID: <296361.rc1527559052@nixpkgs.nixlore.dev>
In-Reply-To: <296361.patch.466b994af99a@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.patch.466b994af99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1527559052
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/workout-tracker.nix b/nixos/modules/services/misc/workout-tracker.nix
> @@ -0,0 +1,121 @@
> [...]
> +      enable = lib.mkEnableOption "A workout tracking web application for personal use (or family, friends), geared towards running and other GPX-based activities";
> +
> +      package = lib.mkPackageOption pkgs "workout-tracker" { };
> +
> +      address = mkOption {
> +        type = types.str;
> +        default = "localhost";
> +        description = lib.mdDoc "Web interface address.";

You can also remove all `lib.mdDoc` as it has no effect anymore (just use the string),
