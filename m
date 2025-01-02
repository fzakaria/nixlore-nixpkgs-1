From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Thu, 02 Jan 2025 10:35:20 +0000
Message-ID: <366194.rc1900739727@nixpkgs.nixlore.dev>
In-Reply-To: <366194.patch.cc192b69143c@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.patch.cc192b69143c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1900739727
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openstreetmap-carto/package.nix b/pkgs/by-name/op/openstreetmap-carto/package.nix
> @@ -0,0 +1,210 @@
> +{
> +  carto,

Personally, I like when the list of function parameters is logically separated - `lib` and functions first and then packages (see [gdal](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gdal/default.nix) as an example).
