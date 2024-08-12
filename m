From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyprland: 0.41.2 -> 0.42.0; aquamarine: 0.2.0 -> 0.3.1
Date: Mon, 12 Aug 2024 12:43:34 +0000
Message-ID: <333074.rc1713694669@nixpkgs.nixlore.dev>
In-Reply-To: <333074.rc1713666291@nixpkgs.nixlore.dev>
References: <333074@nixpkgs.nixlore.dev> <333074.rc1713666291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333074#discussion_r1713694669
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
> @@ -191,6 +196,9 @@ stdenv.mkDerivation (finalAttrs: {
>        wozeparrot
>      ];
>      mainProgram = "Hyprland";
> -    platforms = lib.platforms.linux;
> +    platforms = lib.concatLists [
> +      lib.platforms.linux
> +      lib.platforms.freebsd
> +    ];

Done
