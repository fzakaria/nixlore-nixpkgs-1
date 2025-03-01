From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [24.11] otb: init at 9.0.0
Date: Sat, 01 Mar 2025 10:39:46 +0000
Message-ID: <386032.rc1976383715@nixpkgs.nixlore.dev>
In-Reply-To: <386032.rc1976380179@nixpkgs.nixlore.dev>
References: <386032@nixpkgs.nixlore.dev> <386032.rc1976380179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386032#discussion_r1976383715
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "otb";
> +  version = "9.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "orfeotoolbox";
> +    repo = "otb";
> +    rev = finalAttrs.version;

Thanks @GaetanLepage !

Should I just override the commit for something because I just cherry picked what was already approved [here](https://github.com/NixOS/nixpkgs/pull/325630/commits/5f047b8cc62d67f3074fd1d935300f902347539f) ?
