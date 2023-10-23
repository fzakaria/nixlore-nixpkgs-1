From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyprland: init at 1.4.1
Date: Mon, 23 Oct 2023 22:41:40 +0000
Message-ID: <263010.rc1369332971@nixpkgs.nixlore.dev>
In-Reply-To: <263010.patch.6530f35f4e74@nixpkgs.nixlore.dev>
References: <263010@nixpkgs.nixlore.dev> <263010.patch.6530f35f4e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263010#discussion_r1369332971
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, fetchFromGitHub
> +, python311
> +}:

When the list is so short I think it's better to write it in one line.
```suggestion
{ lib, fetchFromGitHub, python311 }:
```
