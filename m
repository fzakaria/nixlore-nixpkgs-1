From: "iliayar" <iliayar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyprland: 1.4.1 -> 1.5.3
Date: Thu, 16 Nov 2023 22:37:08 +0000
Message-ID: <267044.rc1396448670@nixpkgs.nixlore.dev>
In-Reply-To: <267044.rc1396439486@nixpkgs.nixlore.dev>
References: <267044@nixpkgs.nixlore.dev> <267044.rc1396439486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267044#discussion_r1396448670
X-GitHub-Login: iliayar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
> @@ -26,7 +26,6 @@ python3Packages.buildPythonApplication rec {
>      "pyprland.common"
>      "pyprland.plugins"
>      "pyprland.plugins.interface"
> -    "pyprland.plugins.ironbar"

Because of this https://github.com/hyprland-community/pyprland/blob/main/pyprland/ipc.py#L14
It executes on `import`. But there is no `HYPRLAND_INSTANCE_SIGNATURE` when building package
