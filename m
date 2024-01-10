From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Wed, 10 Jan 2024 15:57:47 +0000
Message-ID: <273641.rc1447587288@nixpkgs.nixlore.dev>
In-Reply-To: <273641.rc1446544712@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.rc1446544712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1447587288
X-GitHub-Login: WolfangAukang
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

Ok, fair enough. You can mark it as resolved then.
