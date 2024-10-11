From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legcord: init at 1.0.0, armcord: remove, add throw with migration details
Date: Fri, 11 Oct 2024 22:04:18 +0000
Message-ID: <347971.rc1797458431@nixpkgs.nixlore.dev>
In-Reply-To: <347971.rc1797449750@nixpkgs.nixlore.dev>
References: <347971@nixpkgs.nixlore.dev> <347971.rc1797449750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347971#discussion_r1797458431
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
> @@ -3,18 +3,18 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "ArmCord";
> -    repo = "ArmCord";
> +    owner = "Legcord";
> +    repo = "Legcord";
>      rev = "v${version}";
>      hash = "sha256-rCcjanmr4s9Nc5QB3Rb5ptKF/Ge8PSZt0WvgIul3RGs=";

Sadly it’s not even a locale cache thing; cache.nixos.org will happily give you the old FOD. Sorry for failing to catch this.
