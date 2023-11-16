From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animatch: init at 1.0.3
Date: Thu, 16 Nov 2023 20:46:05 +0000
Message-ID: <267948.rc1396315925@nixpkgs.nixlore.dev>
In-Reply-To: <267948.patch.1284b391774a@nixpkgs.nixlore.dev>
References: <267948@nixpkgs.nixlore.dev> <267948.patch.1284b391774a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267948#discussion_r1396315925
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/animatch/default.nix b/pkgs/games/animatch/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "-DLIBSUPERDERPY_STATIC=ON"  # recommended by upstream for coexistence with other superderpy games
> +  ];
> +
> +  meta = {
> +    homepage = "https://gitlab.com/HolyPangolin/animatch/";
> +    description = "a match-three game with cute animals";
> +    longDescription = ''
> +      The game was made for [Purism, SPC](https://puri.sm/)

I think `longDescripition` is usually understandable without reading `description`, so it's better to mention that the game is match-3 somewhere in it.
