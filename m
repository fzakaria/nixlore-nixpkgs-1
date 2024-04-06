From: "mateusauler" <mateusauler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Insomnium: 0.2.3-a init.
Date: Sat, 06 Apr 2024 15:18:31 +0000
Message-ID: <283701.rc1554627362@nixpkgs.nixlore.dev>
In-Reply-To: <283701.patch.5496ac33a51e@nixpkgs.nixlore.dev>
References: <283701@nixpkgs.nixlore.dev> <283701.patch.5496ac33a51e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283701#discussion_r1554627362
X-GitHub-Login: mateusauler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnium/default.nix b/pkgs/development/web/insomnium/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +      "https://raw.githubusercontent.com/ArchGPT/insomnium/main/packages/insomnia/src/icons/icon.png";
> +    hash = "sha256-oz/x2kzMOHhoTut/G9SUdI+yXNbv/RT2Y1XN49PJslo=";
> +  };
> +
> +  desktopItem = makeDesktopItem {
> +    name = "insomnium";
> +    desktopName = "Insomnium";
> +    comment = "Tiling window manager for macOS along the lines of xmonad.";

I believe this comment is for another package. Maybe this could be `meta.description`?
