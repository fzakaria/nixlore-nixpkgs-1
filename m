From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Mon, 20 Jan 2025 10:08:35 +0000
Message-ID: <366194.rc1922138228@nixpkgs.nixlore.dev>
In-Reply-To: <366194.patch.cc192b69143c@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.patch.cc192b69143c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1922138228
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openstreetmap-carto/package.nix b/pkgs/by-name/op/openstreetmap-carto/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +  carto,
> +  gdal,
> +  hanazono,
> +  nixosTests,
> +  noto-fonts,
> +  python3,
> +  runCommand,
> +  symlinkJoin,

```suggestion
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  fetchurl,
  nixosTests,
  runCommand,
  symlinkJoin,

  carto,
  gdal,
  hanazono,
  noto-fonts,
  python3,
```
