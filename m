From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twilight-kde: init at 0-unstable-2023-03-10
Date: Wed, 30 Oct 2024 10:16:46 +0000
Message-ID: <340903.rc1822296059@nixpkgs.nixlore.dev>
In-Reply-To: <340903.patch.d4be6fd79c24@nixpkgs.nixlore.dev>
References: <340903@nixpkgs.nixlore.dev> <340903.patch.d4be6fd79c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340903#discussion_r1822296059
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twilight-kde/package.nix b/pkgs/by-name/tw/twilight-kde/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A light clean theme for KDE Plasma desktop";
> +    homepage = "https://github.com/yeyushengfan258/Twilight-kde";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ dretyuiop ];
> +  };

```suggestion
  meta = {
    description = "Light, clean theme for KDE Plasma desktop";
    homepage = "https://github.com/yeyushengfan258/Twilight-kde";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ dretyuiop ];
  };
```
