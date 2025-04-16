From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: 5.10.4 -> 5.11
Date: Wed, 16 Apr 2025 13:33:20 +0000
Message-ID: <398994.rc2046951889@nixpkgs.nixlore.dev>
In-Reply-To: <398994.rc2046899325@nixpkgs.nixlore.dev>
References: <398994@nixpkgs.nixlore.dev> <398994.rc2046899325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398994#discussion_r2046951889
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

yes, I've seen that :/
It could be related to https://github.com/orgs/WeblateOrg/discussions/11059.
