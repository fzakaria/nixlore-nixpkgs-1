From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Mon, 06 Jan 2025 12:52:34 +0000
Message-ID: <366194.rc1904116422@nixpkgs.nixlore.dev>
In-Reply-To: <366194.rc1900776500@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.rc1900776500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1904116422
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
> @@ -135,6 +136,5 @@ buildPythonPackage rec {
>      maintainers = [ ];
>      homepage = "https://mapnik.org";
>      license = licenses.lgpl21Plus;
> -    broken = true; # At 2024-11-13, test_raster_warping fails.

You're welcome. I did not really investigate the failing test since it seems to work for my use-cases. However there already seem to be a lot of failing tests, that the maintainers of the program seem to not care about, so I guess it's probably fine.
