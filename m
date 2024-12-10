From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Tue, 10 Dec 2024 10:32:00 +0000
Message-ID: <355116.rc1877819410@nixpkgs.nixlore.dev>
In-Reply-To: <355116.r2491834589@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.r2491834589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1877819410
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/slicer3d/default.nix b/pkgs/applications/science/biology/slicer3d/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  '';
> +
> +  desktopItems = [
> +    desktopItem
> +  ];
> +
> +  meta = with lib; {
> +    description = "Multi-platform, free open source software for visualization and image computing.";

No sentence-final periods (see pkgs/README.md for description guidelines)
```suggestion
    description = "Multi-platform, free open source software for visualization and image computing";
```
