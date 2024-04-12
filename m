From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] charmcraft: init at 2.6.0
Date: Fri, 12 Apr 2024 09:10:08 +0000
Message-ID: <303369.rc1562276183@nixpkgs.nixlore.dev>
In-Reply-To: <303369.patch.6922c8caa358@nixpkgs.nixlore.dev>
References: <303369@nixpkgs.nixlore.dev> <303369.patch.6922c8caa358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303369#discussion_r1562276183
X-GitHub-Login: SuperSandro2000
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

Why not use the relaxDeps hook?
