From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-plus-icon-pack: init at unstable-2023-11-07
Date: Wed, 08 Nov 2023 05:30:57 +0000
Message-ID: <266188.rc1386014611@nixpkgs.nixlore.dev>
In-Reply-To: <266188.r1719399394@nixpkgs.nixlore.dev>
References: <266188@nixpkgs.nixlore.dev> <266188.r1719399394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266188#discussion_r1386014611
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/gruvbox-plus-icon-pack/default.nix b/pkgs/data/icons/gruvbox-plus-icon-pack/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  dontDropIconThemeCache = true;
> +
> +  meta = with lib; {
> +    description = "Gruvbox Plus icon pack for Linux desktops based on Gruvbox color theme.";
> +    homepage = "https://github.com/SylEleuth/gruvbox-plus-icon-pack";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.eureka-cpu ];

```suggestion
    maintainers = with maintainers; [ eureka-cpu ];
```
