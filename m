From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Mon, 04 Aug 2025 19:08:17 +0000
Message-ID: <422562.rc2252355717@nixpkgs.nixlore.dev>
In-Reply-To: <422562.patch.a58b98e968e4@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev> <422562.patch.a58b98e968e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2252355717
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmw/package.nix b/pkgs/by-name/op/openmw/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +    mygui
> +    openal
> +    osg'
> +    recastnavigation
> +    unshield
> +    yaml-cpp
> +  ]
> +  ++ (with qt6Packages; [ qttools ]);

Are you sure qttools shouldn't go into native I instead?
