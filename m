From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.cppyy: init at 3.5.0
Date: Wed, 29 Jan 2025 13:52:45 +0000
Message-ID: <377524.rc1933922715@nixpkgs.nixlore.dev>
In-Reply-To: <377524.patch.819a7ad50cd7@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev> <377524.patch.819a7ad50cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524#discussion_r1933922715
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cppyy-backend/default.nix b/pkgs/development/python-modules/cppyy-backend/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "cppyy-backend";
> +  version = "1.15.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "wlav";
> +    repo = "cppyy-backend";
> +    rev = "clingwrapper-${version}";

tag?
