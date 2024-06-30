From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.astropy: apply patch removing the usage of polyfill.io
Date: Sun, 30 Jun 2024 16:28:39 +0000
Message-ID: <323595.rc1660211949@nixpkgs.nixlore.dev>
In-Reply-To: <323595.rc1660207004@nixpkgs.nixlore.dev>
References: <323595@nixpkgs.nixlore.dev> <323595.rc1660207004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323595#discussion_r1660211949
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
> @@ -83,6 +92,8 @@ buildPythonPackage rec {
>      "test_sidereal_lon_independent"
>      "test_timedelta_full_precision_arithmetic"
>      "test_datetime_to_timedelta"
> +
> +    "test_datetime_difference_agrees_with_timedelta_no_hypothesis"

It's not but the test failed multiple times with it on my machine. It's also quite close to some that were disabled recently for the same reason.
