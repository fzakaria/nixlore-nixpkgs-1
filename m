From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: 5.10.4 -> 5.11
Date: Wed, 16 Apr 2025 21:55:41 +0000
Message-ID: <398994.rc2047823337@nixpkgs.nixlore.dev>
In-Reply-To: <398994.rc2046899325@nixpkgs.nixlore.dev>
References: <398994@nixpkgs.nixlore.dev> <398994.rc2046899325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398994#discussion_r2047823337
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -40,14 +40,9 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      tag = "weblate-${version}";
> -    hash = "sha256-ReODTMaKMkvbaR8JETSeOrXxQIsL1Vy1pjKYWo5mw+A=";
> +    hash = "sha256-A1XnXr97DhAZpDlttsMTBjOgdSO/bEN5jfOgZrzcxQo=";
>    };
>  
> -  patches = [
> -    # FIXME This shouldn't be necessary and probably has to do with some dependency mismatch.
> -    ./cache.lock.patch

It might be an issue with the version of some dependency... @erictapen would you be able to try sorting this out? I can help with testing, but I'm not sure I will have the time to fix this issue...
