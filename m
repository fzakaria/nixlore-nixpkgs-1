From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fortio: init at 0.4
Date: Sat, 22 Feb 2025 23:43:07 +0000
Message-ID: <381189.rc1966626552@nixpkgs.nixlore.dev>
In-Reply-To: <381189.patch.ccb60b2b8d4f@nixpkgs.nixlore.dev>
References: <381189@nixpkgs.nixlore.dev> <381189.patch.ccb60b2b8d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381189#discussion_r1966626552
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fortio/default.nix b/pkgs/development/python-modules/fortio/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "fortio";
> +  version = "0.4";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "syrte";
> +    repo = pname;

use of pname like this is discouraged
