From: "pongo1231" <pongo1231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duperemove: 0.13 -> 0.14
Date: Sun, 19 Nov 2023 12:56:12 +0000
Message-ID: <268388.rc1398395542@nixpkgs.nixlore.dev>
In-Reply-To: <268388.rc1398347593@nixpkgs.nixlore.dev>
References: <268388@nixpkgs.nixlore.dev> <268388.rc1398347593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268388#discussion_r1398395542
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/duperemove/default.nix b/pkgs/tools/filesystems/duperemove/default.nix
> @@ -14,31 +14,22 @@
> [...]
> -    hash = "sha256-D3+p8XgokKIHEwZnvOkn7cionVH1gsypcURF+PBpugY=";
> +    hash = "sha256-dz7ZswOUDmWxzVM3j5GTlC/Tu8Wfgyn1QT5nIqBanrs=";
>    };
>  
> -  patches = [
> -    # Use variable instead of hardcoding pkg-config
> -    # https://github.com/markfasheh/duperemove/pull/315
> -    (fetchpatch2 {

Done.
