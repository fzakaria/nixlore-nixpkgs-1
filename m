From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Sun, 22 Sep 2024 11:08:14 +0000
Message-ID: <342961.rc1770524261@nixpkgs.nixlore.dev>
In-Reply-To: <342961.rc1770206446@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev> <342961.rc1770206446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#discussion_r1770524261
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libimobiledevice-glue/default.nix b/pkgs/development/libraries/libimobiledevice-glue/default.nix
> @@ -1,26 +1,30 @@
> [...]
> +  fetchFromGitHub,
> +
> +  autoreconfHook,
> +  pkg-config,
>  
> -stdenv.mkDerivation rec {
> +  libplist,
> +  nix-update-script,

Actually a good point. I was thinking about that since some had it. Will try unstableGituUpdater first as it _sounds_ like it may be better suited to libimobiledevice's strange release choice of no tag bumps
