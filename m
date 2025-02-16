From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.helium: init at 5.1.1
Date: Sun, 16 Feb 2025 18:11:32 +0000
Message-ID: <382605.rc1957382747@nixpkgs.nixlore.dev>
In-Reply-To: <382605.patch.cee7d95f1f29@nixpkgs.nixlore.dev>
References: <382605@nixpkgs.nixlore.dev> <382605.patch.cee7d95f1f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382605#discussion_r1957382747
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/helium/default.nix b/pkgs/development/python-modules/helium/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "helium";
> +  version = "5.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-cpnJJVRlPOpftoakyzc1ZsmCr2yqE/rv2qP8dc89ngY=";
> +  };

fetchFromGitHub is preferred because it includes tests
