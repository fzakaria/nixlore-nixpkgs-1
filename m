From: "seirl" <seirl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyvoro: mark as broken and unmaintained, preparing for removal
Date: Sat, 25 Nov 2023 13:26:27 +0000
Message-ID: <269886.rc1404908985@nixpkgs.nixlore.dev>
In-Reply-To: <269886.rc1404883636@nixpkgs.nixlore.dev>
References: <269886@nixpkgs.nixlore.dev> <269886.rc1404883636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269886#discussion_r1404908985
X-GitHub-Login: seirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvoro/default.nix b/pkgs/development/python-modules/pyvoro/default.nix
> @@ -12,6 +12,16 @@ buildPythonPackage rec {
> [...]
> +  # newer versions of the CPython C API.
> +  #
> +  # Upstream explicitly removed the Cython source files from the source
> +  # distribution, making it impossible for us to force-compile them:
> +  # https://github.com/joe-jordan/pyvoro/commit/922bba6db32d44c2e1825228627a25aa891f9bc1
> +  #
> +  # No upstream activity since 2014.
> +  broken = true;

Fixed, thanks
