From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-disk: fix missing libstdc++.so.6
Date: Thu, 03 Apr 2025 14:36:26 +0000
Message-ID: <391887.rc2027151071@nixpkgs.nixlore.dev>
In-Reply-To: <391887.rc2027147376@nixpkgs.nixlore.dev>
References: <391887@nixpkgs.nixlore.dev> <391887.rc2027147376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391887#discussion_r2027151071
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-disk/package.nix b/pkgs/by-name/ya/yandex-disk/package.nix
> @@ -66,6 +66,7 @@ stdenv.mkDerivation rec {
>      description = "Free cloud file storage service";
>      maintainers = with lib.maintainers; [ smironov jagajaga ];
>      platforms = [ "i686-linux" "x86_64-linux" ];
> +

i just formatted :(
