From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysolfc: 2.20.1 -> 2.21.0
Date: Thu, 08 Feb 2024 07:00:46 +0000
Message-ID: <287161.rc1482485741@nixpkgs.nixlore.dev>
In-Reply-To: <287161.patch.ea67eb20789f@nixpkgs.nixlore.dev>
References: <287161@nixpkgs.nixlore.dev> <287161.patch.ea67eb20789f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287161#discussion_r1482485741
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
> @@ -7,21 +7,21 @@
> [...]
> -    url = "https://versaweb.dl.sourceforge.net/project/pysolfc/PySolFC-Cardsets/PySolFC-Cardsets-2.2/PySolFC-Cardsets-2.2.tar.bz2";
> +    url = "mirror://sourceforge/${pname}/PySolFC-Cardsets-2.2.tar.bz2";
>      hash = "sha256-mWJ0l9rvn9KeZ9rCWy7VjngJzJtSQSmG8zGcYFE4yM0=";
>    };
>  
>    music = fetchzip {
> -    url = "https://versaweb.dl.sourceforge.net/project/pysolfc/PySol-Music/PySol-Music-4.50/pysol-music-4.50.tar.xz";
> +    url = "mirror://sourceforge/${pname}/pysol-music-4.50.tar.xz";

```suggestion
    url = "mirror://sourceforge/pysolfc/pysol-music-4.50.tar.xz";
```
