From: "CarlosCraveiro" <CarlosCraveiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Tue, 09 Jan 2024 23:11:07 +0000
Message-ID: <273641.rc1446713523@nixpkgs.nixlore.dev>
In-Reply-To: <273641.rc1446544712@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.rc1446544712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1446713523
X-GitHub-Login: CarlosCraveiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +}:
> +
> +let
> +  version = "0.4.15";
> +  release = "SR10";
> +  branch = "simulide_0.4.14"; # the branch name does not mach the version for some reason
> +  rev = "291";
> +  sha256 = "sha256-BBoZr/S2pif0Jft5wrem8y00dXl08jq3kFiIUtOr3LM=";

As @TomaSajt  said apparently there isn't a `hash` option for `fetchbzr`.  I tried to use `hash` when we migrate from appImage to compiling everything from source, but I ran into this problem.
