From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cargo-gra: init at 0.6.0; karlender: 0.9.2 -> 0.10.4, refactor
Date: Wed, 06 Nov 2024 08:52:17 +0000
Message-ID: <353793.rc1830611109@nixpkgs.nixlore.dev>
In-Reply-To: <353793.rc1830594812@nixpkgs.nixlore.dev>
References: <353793@nixpkgs.nixlore.dev> <353793.rc1830594812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353793#discussion_r1830611109
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karlender/package.nix b/pkgs/by-name/ka/karlender/package.nix
> @@ -52,12 +75,14 @@ rustPlatform.buildRustPackage rec {
> [...]
>      description = "Mobile-friendly GTK calendar application";
>      mainProgram = "karlender";
>      homepage = "https://gitlab.com/floers/karlender";
> -    license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ chuangzhu ];
> -    platforms = platforms.linux;
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ chuangzhu ];

OK.
