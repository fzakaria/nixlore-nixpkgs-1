From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyprland: init at 1.4.1
Date: Thu, 26 Oct 2023 22:54:30 +0000
Message-ID: <263010.rc1373902471@nixpkgs.nixlore.dev>
In-Reply-To: <263010.rc1373901421@nixpkgs.nixlore.dev>
References: <263010@nixpkgs.nixlore.dev> <263010.rc1373901421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263010#discussion_r1373902471
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
> @@ -0,0 +1,30 @@
> +{ lib, fetchFromGitHub, python3Packages }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "pyprland";
> +  version = "1.4.1";
> +  format = "pyproject";
> +

Defined here: https://github.com/hyprland-community/pyprland/blob/1653d383d363062f49769f67d0dc27c3b3b1c735/pyproject.toml#L15
