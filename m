From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-cosmic: unstable-2023-12-07 -> 0-unstable-2024-02-23
Date: Tue, 18 Jun 2024 12:12:40 +0000
Message-ID: <292600.rc1644362404@nixpkgs.nixlore.dev>
In-Reply-To: <292600.patch.3e3c27bef8b8@nixpkgs.nixlore.dev>
References: <292600@nixpkgs.nixlore.dev> <292600.patch.3e3c27bef8b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292600#discussion_r1644362404
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
> @@ -7,33 +7,44 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "pop-os";
> -    repo = pname;
> -    rev = "23b3e5a1b9fa76e30266f29949d54e97c2fadf6e";
> -    hash = "sha256-AqwJ3bV8Xz0MpY/ZmWgE9vNJIACX5SVeIYbSewyG/Bs=";
> +    repo = "xdg-desktop-portal-cosmic";
> +    rev = "f6d394e5d05b6acdf7d39d5211d4dca02b419e39";

Last commit is `5f38044f15656fb946c146b03f479d0931a093e0` from ` May 30, 2024`

Care to update? I can review it once you have updated it.
