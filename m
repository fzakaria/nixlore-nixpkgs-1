From: "wenjinnn" <wenjinnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-network-manager: init at 2024-09-03
Date: Sat, 01 Mar 2025 05:09:58 +0000
Message-ID: <379331.rc1976304096@nixpkgs.nixlore.dev>
In-Reply-To: <379331.rc1975849003@nixpkgs.nixlore.dev>
References: <379331@nixpkgs.nixlore.dev> <379331.rc1975849003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379331#discussion_r1976304096
X-GitHub-Login: wenjinnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-network-manager/package.nix b/pkgs/by-name/ro/rofi-network-manager/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      networkmanager
> +    ]
> +    ++ lib.optionals (backend == "x11") [
> +      rofi
> +    ]
> +    ++ lib.optionals (backend == "wayland") [
> +      rofi-wayland
> +    ]

Yes, sounds reasonable. Unless the user only install this pkg without rofi. but I can assume that this will hardly happen.
