From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] charmcraft: init at 2.6.0
Date: Tue, 16 Apr 2024 09:55:12 +0000
Message-ID: <303369.rc1567081802@nixpkgs.nixlore.dev>
In-Reply-To: <303369.rc1562276183@nixpkgs.nixlore.dev>
References: <303369@nixpkgs.nixlore.dev> <303369.rc1562276183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303369#discussion_r1567081802
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-providers/default.nix b/pkgs/development/python-modules/craft-providers/default.nix
> @@ -46,7 +46,7 @@ buildPythonPackage rec {
>      # The urllib3 incompat: https://github.com/msabramo/requests-unixsocket/pull/69
>      # This is already patched in nixpkgs.
>      substituteInPlace pyproject.toml \
> -      --replace-fail "setuptools==67.8.0" "setuptools" \
> +      --replace-fail "setuptools==69.1.1" "setuptools" \

This doesn't seem to work with pyproject-only projects, or at least I can't make it work
