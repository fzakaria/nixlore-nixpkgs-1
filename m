From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Thu, 02 Jan 2025 11:20:32 +0000
Message-ID: <366194.rc1900776500@nixpkgs.nixlore.dev>
In-Reply-To: <366194.patch.b8b31c5a1d99@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.patch.b8b31c5a1d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1900776500
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
> @@ -135,6 +136,5 @@ buildPythonPackage rec {
>      maintainers = [ ];
>      homepage = "https://mapnik.org";
>      license = licenses.lgpl21Plus;
> -    broken = true; # At 2024-11-13, test_raster_warping fails.

Thanks for unbreaking !
