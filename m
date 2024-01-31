From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste64: add package
Date: Wed, 31 Jan 2024 08:39:49 +0000
Message-ID: <285232.rc1472475881@nixpkgs.nixlore.dev>
In-Reply-To: <285232.rc1472466712@nixpkgs.nixlore.dev>
References: <285232@nixpkgs.nixlore.dev> <285232.rc1472466712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285232#discussion_r1472475881
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +        fmodex
> +        libxkbcommon
> +        systemd
> +        alsa-lib
> +        libselinux
> +      ]
> +      ++ lib.optionals withWayland [ wayland ]
> +      ++ lib.optionals withSELinux [ libselinux ];

Forgot to remove those two, thank you.
