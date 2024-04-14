From: "DamitusThyYeetus123" <DamitusThyYeetus123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openttd: 13.4 -> 14.1
Date: Sun, 14 Apr 2024 08:07:45 +0000
Message-ID: <303969.rc1564548726@nixpkgs.nixlore.dev>
In-Reply-To: <303969.rc1564545116@nixpkgs.nixlore.dev>
References: <303969@nixpkgs.nixlore.dev> <303969.rc1564545116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303969#discussion_r1564548726
X-GitHub-Login: DamitusThyYeetus123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
> @@ -32,11 +32,11 @@ let
> [...]
>    pname = "openttd";
> -  version = "13.4";
> +  version = "14.0";
>  
>    src = fetchurl {
>      url = "https://cdn.openttd.org/openttd-releases/${version}/${pname}-${version}-source.tar.xz";
> -    hash = "sha256-Kh3roBv+WOIYiHn0UMP6TzgZJxq0m/NI3WZUXwQNFG8=";
> +    hash = "sha256-lvdquFiBal4wA4reBpLm6/NQufcL8Zx7SN2oRciEGLE=";

So would switching from fetchurl to fetchzip be preferred? If so I'll add that to this PR.
Edit: Just tested the change, matches up better with the hash i'm getting from nix-hash so I might add it anyways.
