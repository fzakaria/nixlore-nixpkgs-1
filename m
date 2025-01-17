From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygeocodio: init at 1.4.0
Date: Fri, 17 Jan 2025 13:48:46 +0000
Message-ID: <371964.rc1920219069@nixpkgs.nixlore.dev>
In-Reply-To: <371964.rc1917936015@nixpkgs.nixlore.dev>
References: <371964@nixpkgs.nixlore.dev> <371964.rc1917936015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371964#discussion_r1920219069
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygeocodio/default.nix b/pkgs/development/python-modules/pygeocodio/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pygeocodio";
> +  version = "1.4.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Most of the other packages I looked at use Pypi. I will use GitHub from now on.
