From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.cppyy: init at 3.5.0
Date: Wed, 29 Jan 2025 13:53:03 +0000
Message-ID: <377524.rc1933923180@nixpkgs.nixlore.dev>
In-Reply-To: <377524.patch.a2b1a0c8fcbd@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev> <377524.patch.a2b1a0c8fcbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524#discussion_r1933923180
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cpycppyy/default.nix b/pkgs/development/python-modules/cpycppyy/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pname = "CPyCppyy";
> +  version = "1.13.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    inherit pname version;
> +    owner = "wlav";
> +    repo = pname;

use of pname is discouraged
