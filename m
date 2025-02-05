From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-utils: 22.1.0 -> 24.0.1
Date: Wed, 05 Feb 2025 19:39:37 +0000
Message-ID: <361734.rc1943566565@nixpkgs.nixlore.dev>
In-Reply-To: <361734.patch.c96f616f8ed9@nixpkgs.nixlore.dev>
References: <361734@nixpkgs.nixlore.dev> <361734.patch.c96f616f8ed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361734#discussion_r1943566565
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgpu-utils/package.nix b/pkgs/by-name/wg/wgpu-utils/package.nix
> @@ -14,13 +14,13 @@
> [...]
>      repo = "wgpu";
> -    rev = "v${version}";
> -    hash = "sha256-Gtq0xYZoWNwW+BKVLqVVKGqc+4HjaD7NN1hlzyFP5g0=";
> +    tag = "wgpu-v${version}";
> +    hash = "sha256-aBBAV3oRPm8eFKdDaHr/YMCKPgoSmeKhFC9Ukz+Gd1I=";
>    };
>  
>    cargoLock = {

Could you please try with `useFetchCargoVendor = true;` instead of vendoring the `Cargo.lock` file?
