From: "dragonginger10" <dragonginger10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Discover-overlay: init at 0.7.0
Date: Thu, 11 Apr 2024 22:36:42 +0000
Message-ID: <295938.rc1561823802@nixpkgs.nixlore.dev>
In-Reply-To: <295938.rc1561687481@nixpkgs.nixlore.dev>
References: <295938@nixpkgs.nixlore.dev> <295938.rc1561687481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295938#discussion_r1561823802
X-GitHub-Login: dragonginger10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discover-overlay/package.nix b/pkgs/by-name/di/discover-overlay/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pygobject3
> +    websocket-client
> +    pyxdg
> +    requests
> +    pillow
> +    xlib
> +  ];
> +

This makes it so the icon is found, though it still gives an error cause that error pops up if the image isn't found in two other places. annoying but not breaking
