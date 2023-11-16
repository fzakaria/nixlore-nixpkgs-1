From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyprland: 1.4.1 -> 1.5.3
Date: Thu, 16 Nov 2023 22:28:06 +0000
Message-ID: <267044.rc1396439486@nixpkgs.nixlore.dev>
In-Reply-To: <267044.patch.4fac5fb24f95@nixpkgs.nixlore.dev>
References: <267044@nixpkgs.nixlore.dev> <267044.patch.4fac5fb24f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267044#discussion_r1396439486
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
> @@ -26,7 +26,6 @@ python3Packages.buildPythonApplication rec {
>      "pyprland.common"
>      "pyprland.plugins"
>      "pyprland.plugins.interface"
> -    "pyprland.plugins.ironbar"

Why aren't the rest of the plug-ins in this list as well? (I barely have any experience with python so it's possible that this question might be stupid)
