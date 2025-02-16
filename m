From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyside6-qtads: init at 4.3.1.1
Date: Sun, 16 Feb 2025 21:46:55 +0000
Message-ID: <370105.rc1957421770@nixpkgs.nixlore.dev>
In-Reply-To: <370105.patch.b60b02b8e3d2@nixpkgs.nixlore.dev>
References: <370105@nixpkgs.nixlore.dev> <370105.patch.b60b02b8e3d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370105#discussion_r1957421770
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmake-build-extension/default.nix b/pkgs/development/python-modules/cmake-build-extension/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "cmake-build-extension";
> +  version = "0.6.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "diegoferigo";
> +    repo = "cmake-build-extension";
> +    rev = "v${version}";

use tag
