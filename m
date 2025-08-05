From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Tue, 05 Aug 2025 00:25:30 +0000
Message-ID: <422562.rc2252838298@nixpkgs.nixlore.dev>
In-Reply-To: <422562.rc2252355717@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev> <422562.rc2252355717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2252838298
X-GitHub-Login: SigmaSquadron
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

Nope, I am definitely not sure, but I'm now rebuilding with `strictDeps` enabled, which should iron out these issues.
