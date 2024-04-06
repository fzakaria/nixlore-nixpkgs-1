From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sat, 06 Apr 2024 10:08:21 +0000
Message-ID: <300402.rc1554560869@nixpkgs.nixlore.dev>
In-Reply-To: <300402.patch.e683c1658d06@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev> <300402.patch.e683c1658d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#discussion_r1554560869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
> @@ -80,6 +86,7 @@ let
>      else throw "[DFHack] Unsupported Dwarf Fortress version: ${dfVersion}";
>  
>    version = release.dfHackRelease;
> +  isV50 = lib.versionAtLeast version "50.0";

same here
