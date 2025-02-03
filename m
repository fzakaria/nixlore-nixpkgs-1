From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rune-player: init at 1.1.0
Date: Mon, 03 Feb 2025 22:54:47 +0000
Message-ID: <378687.rc1940238653@nixpkgs.nixlore.dev>
In-Reply-To: <378687.patch.0f018be1e767@nixpkgs.nixlore.dev>
References: <378687@nixpkgs.nixlore.dev> <378687.patch.0f018be1e767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378687#discussion_r1940238653
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rune-player/package.nix b/pkgs/by-name/ru/rune-player/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +    description = "Experience timeless melodies with a music player that blends classic design with modern technology";
> +    homepage = "https://github.com/Losses/rune";
> +    license = with lib.licenses; [
> +      mpl20
> +      mit
> +      asl20
> +    ];
> +    maintainers = with lib.maintainers; [ ];

New packages need to have a maintainer. Consider adding yourself or finding someone who wants to adopt this package.
