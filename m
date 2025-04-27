From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] froide: 0-unstable-2024-11-12 -> 0-unstable-2025-04-25
Date: Sun, 27 Apr 2025 11:19:25 +0000
Message-ID: <402061.rc2062598141@nixpkgs.nixlore.dev>
In-Reply-To: <402061.patch.0545b0b9000e@nixpkgs.nixlore.dev>
References: <402061@nixpkgs.nixlore.dev> <402061.patch.0545b0b9000e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402061#discussion_r2062598141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
> @@ -53,7 +53,7 @@
>    enableFlight ? stdenv.buildPlatform == stdenv.hostPlatform,
>    enableJemalloc ? !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isAarch64,
>    enableS3 ? true,
> -  enableGcs ? !stdenv.hostPlatform.isDarwin,
> +  enableGcs ? !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isRiscV64,

Would be nice to have some comment here
