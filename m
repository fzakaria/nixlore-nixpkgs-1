From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animatch: init at 1.0.3
Date: Fri, 17 Nov 2023 00:20:48 +0000
Message-ID: <267948.rc1396526344@nixpkgs.nixlore.dev>
In-Reply-To: <267948.rc1396315925@nixpkgs.nixlore.dev>
References: <267948@nixpkgs.nixlore.dev> <267948.rc1396315925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267948#discussion_r1396526344
X-GitHub-Login: uninsane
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

ah, thanks. i found a slightly better description from [this](https://github.com/dos1/animatch) mirror, which contains the key info i most wanted (that it's touch/mobile/phone-friendly), and updated it with that. i don't think there's really a suitable (and official) long description for this anywhere, so i'll just leave it blank.
