From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Sun, 28 Sep 2025 14:45:11 +0000
Message-ID: <326374.rc2386010026@nixpkgs.nixlore.dev>
In-Reply-To: <326374.patch.67d3481067ea@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev> <326374.patch.67d3481067ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#discussion_r2386010026
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -69,95 +113,37 @@ let
> [...]
> +    xorg.libXext
> +    xorg.libXfixes
> +    xorg.libXi
> +    xorg.libXrandr
> +    xorg.libXrender
> +    xorg.libXtst
> +    xorg.libXScrnSaver
> +  ];

I'd recommend sorting these alphabetically for easier browsing.
