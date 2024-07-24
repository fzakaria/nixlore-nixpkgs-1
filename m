From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 1.6.0 -> 1.6.7
Date: Wed, 24 Jul 2024 13:37:11 +0000
Message-ID: <319391.rc1689826779@nixpkgs.nixlore.dev>
In-Reply-To: <319391.patch.afbd26bca8b6@nixpkgs.nixlore.dev>
References: <319391@nixpkgs.nixlore.dev> <319391.patch.afbd26bca8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319391#discussion_r1689826779
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/statistics/default.nix b/pkgs/development/octave-modules/statistics/default.nix
> @@ -6,23 +6,23 @@
> [...]
> +  version = "1.6.7";
>  
>    src = fetchFromGitHub {
>      owner = "gnu-octave";
>      repo = "statistics";
>      rev = "refs/tags/release-${version}";
> -    sha256 = "sha256-XJXDiVDg3Nw7a/ih49jtkYRmyvAhTfs3LbBQmw+87oc=";
> +    sha256 = "sha256-cXAjUiv4xWPrWf7HQg9Y+JkR7ON9iefKFUGbEr9FGNA=";

```suggestion
    hash = "sha256-cXAjUiv4xWPrWf7HQg9Y+JkR7ON9iefKFUGbEr9FGNA=";
```
