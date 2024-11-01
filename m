From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] phosh: 0.39.0 -> 0.41.0, feedbackd: 0.2.0 -> 0.4.1, squeekboard: 1.38.0 -> 1.41.0, gmobile: init at 0.2.1
Date: Fri, 01 Nov 2024 19:43:05 +0000
Message-ID: <329938.rc1826231290@nixpkgs.nixlore.dev>
In-Reply-To: <329938.rc1826197854@nixpkgs.nixlore.dev>
References: <329938@nixpkgs.nixlore.dev> <329938.rc1826197854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329938#discussion_r1826231290
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
> @@ -17,16 +17,20 @@
> [...]
> -  version = "0.39.0";
> +  version = "0.41.0";
>  
> -  src = fetchurl {
> -    # This tarball includes the meson wrapped subproject 'gmobile'.
> -    url = "https://sources.phosh.mobi/releases/${pname}/${pname}-${version}.tar.xz";
> -    hash = "sha256-9vN4IqGoRHDJQYohycrrSj4ITJHHaSNgPjpEjRCCvUw=";
> +  src = fetchFromGitLab {

IIRC I did this because of [`build: Allow to use shared gmobile`](https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings/-/commit/70dd6e7111ca43c5d533b787e1accdd550fdcb95). Forgot to check the updateScript
