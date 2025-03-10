From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] xdg-desktop-portal: 1.18.4 -> 1.20.0
Date: Mon, 10 Mar 2025 11:49:27 +0000
Message-ID: <387894.rc1987132407@nixpkgs.nixlore.dev>
In-Reply-To: <387894.rc1987130227@nixpkgs.nixlore.dev>
References: <387894@nixpkgs.nixlore.dev> <387894.rc1987130227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387894#discussion_r1987132407
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/xdg-desktop-portal.nix b/nixos/tests/installed-tests/xdg-desktop-portal.nix
> @@ -1,33 +1,34 @@
> [...]
> -          sphinx-copybutton
> -          furo
> -        ]
> -      ))
> +      umockdev
>        wireless-regdb
>      ];
>      # Broken, see comment in the package file.

Oops, forgot to remove this.
