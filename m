From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Fri, 12 Jan 2024 20:33:32 +0000
Message-ID: <280501.rc1450900476@nixpkgs.nixlore.dev>
In-Reply-To: <280501.r1818966581@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.r1818966581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1450900476
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
> @@ -2,7 +2,7 @@
>  
>  luarocks.overrideAttrs (old: {
>    pname = "luarocks-nix";
> -  version = "unstable-2023-10-19";
> +  version = "0-unstable-2023-10-19";

The tags inherited from upstream `luarocks` only go up to `3.7.0`, but the master branch is clearly based on 3.9.2:

![image](https://github.com/NixOS/nixpkgs/assets/23431373/7f03b766-9d3b-4c8e-8068-0032f5669225)

…so there's no winning here, everything is wrong. :slightly_frowning_face:
