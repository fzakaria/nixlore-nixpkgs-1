From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytensor: 2.30.2 -> 2.30.3
Date: Mon, 21 Apr 2025 07:39:10 +0000
Message-ID: <397388.c2817853090@nixpkgs.nixlore.dev>
In-Reply-To: <397388@nixpkgs.nixlore.dev>
References: <397388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397388#issuecomment-2817853090
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> building '/nix/store/k009kmnwjs53pyi90n60bwfxy0ndwlng-source.drv'...
> 
> trying https://github.com/pymc-devs/pytensor/archive/refs/tags/rel-2.30.3.tar.gz
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> 100 4090k    0 4090k    0     0  1238k      0 --:--:--  0:00:03 --:--:-- 1716k
> unpacking source archive /build/download.tar.gz
> error: hash mismatch in fixed-output derivation '/nix/store/k009kmnwjs53pyi90n60bwfxy0ndwlng-source.drv':
>         likely URL: https://github.com/pymc-devs/pytensor/archive/refs/tags/rel-2.30.3.tar.gz
>          specified: sha256-Tsu+q3PeJSIVdW5wRB1RRk4oolXpj58ZbBQ20gaHJ7o=
>             got:    sha256-Iyiuvt86pfz8MmpwgDecKJFVOw+fKpEaA9m1MBA9Yxs=
> ```
> 
> This is because https://github.com/pymc-devs/pytensor/blob/rel-2.30.3/pytensor/_version.py#L29-L31 can change if a new commit is pushed.

Thanks, opened https://github.com/NixOS/nixpkgs/pull/400483.
