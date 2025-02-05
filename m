From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib_4: 4.5.5 -> 4.6
Date: Wed, 05 Feb 2025 10:48:51 +0000
Message-ID: <372230.rc1942647661@nixpkgs.nixlore.dev>
In-Reply-To: <372230.patch.e006d7717422@nixpkgs.nixlore.dev>
References: <372230@nixpkgs.nixlore.dev> <372230.patch.e006d7717422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372230#discussion_r1942647661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hamlib/4.nix b/pkgs/development/libraries/hamlib/4.nix
> @@ -22,11 +22,11 @@ let
> [...]
>    pname = "hamlib";
> -  version = "4.5.5";
> +  version = "4.6";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-YByJ8y7SJelSet49ZNDQXSMgLAWuIf+nflnXDuRZf80=";
> +    sha256 = "sha256-b4c1ebxODvTlQDE+wqzU8Zi1UQ192Tl6SuaP6P8g0Wc=";

```suggestion
    hash = "sha256-b4c1ebxODvTlQDE+wqzU8Zi1UQ192Tl6SuaP6P8g0Wc=";
```
