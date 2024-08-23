From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimx: unstable -> 8.0
Date: Fri, 23 Aug 2024 13:21:25 +0000
Message-ID: <336754.rc1728966136@nixpkgs.nixlore.dev>
In-Reply-To: <336754.patch.2c6ed115122c@nixpkgs.nixlore.dev>
References: <336754@nixpkgs.nixlore.dev> <336754.patch.2c6ed115122c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336754#discussion_r1728966136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -1,13 +1,16 @@
> [...]
>      owner = "matlo";
>      repo = "GIMX-configurations";
>      rev = "c20300f24d32651d369e2b27614b62f4b856e4a0";
> -    sha256 = "02wcjk8da188x7y0jf3p0arjdh9zbb0lla3fxdb28b1xyybfvx5p";
> +    hash = "sha256-t/Ttlvc9LCRW624oSsFaP8EmswJ3OAn86QgF1dCUjAs=";
> +  };
> +  gimx-patch = fetchpatch {
> +    url = "https://github.com/matlo/GIMX/pull/705.patch";

That is not merged, please pull the individual commits
