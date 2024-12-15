From: "NewDawn0" <NewDawn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Sun, 15 Dec 2024 02:39:03 +0000
Message-ID: <364975.rc1885464549@nixpkgs.nixlore.dev>
In-Reply-To: <364975.rc1885068670@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.rc1885068670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1885464549
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ascii-weather/package.nix b/pkgs/by-name/as/ascii-weather/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "NewDawn0";
> +    repo = "asciiWeather";
> +    rev = "70bf111647d064c3fcd0fe672b9fa697f4d060e4";
> +    hash = "sha256-Dcosx6iEnvFCMrmUS7gSLg8re5zl1BXWX/Nu6hr4Pgw=";
> +  };
> +  buildInputs = [
> +    gcc
> +    gnumake

When I remove gcc and gnumake It does not build as gcc is not found. I don't know if this is only specifc to the stdenv on mac, which is why I'll leave it in for now.
