From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badlion-client: 3.15.0 -> 4.3.0
Date: Tue, 23 Jul 2024 16:31:04 +0000
Message-ID: <315505.rc1688368486@nixpkgs.nixlore.dev>
In-Reply-To: <315505.patch.e1f0444f49e6@nixpkgs.nixlore.dev>
References: <315505@nixpkgs.nixlore.dev> <315505.patch.e1f0444f49e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315505#discussion_r1688368486
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/badlion-client/default.nix b/pkgs/games/badlion-client/default.nix
> @@ -25,7 +27,7 @@ in
>        description = "The Most Complete All-In-One Mod Library for Minecraft with 100+ Mods, FPS Improvements, and more";
>        homepage = "https://client.badlion.net";
>        license = with licenses; [ unfree ];
> -      maintainers = with maintainers; [];
> -      platforms = platforms.linux;
> +      maintainers = with maintainers; [ ];
> +      platforms = [ "x86_64-linux" ];

```suggestion
      maintainers = with maintainers; [ ];
      platforms = platforms.linux;
```

@tie apparently tested this on non-x86_64-linux
