From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Update LXQt to version 2.1.0
Date: Fri, 08 Nov 2024 03:07:04 +0000
Message-ID: <354205.rc1833638847@nixpkgs.nixlore.dev>
In-Reply-To: <354205.rc1833615712@nixpkgs.nixlore.dev>
References: <354205@nixpkgs.nixlore.dev> <354205.rc1833615712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354205#discussion_r1833638847
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix b/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    qttools
> +  ];
> +
> +  buildInputs = [
> +    kwindowsystem
> +    liblxqt
> +    libqtxdg
> +    qtsvg

Interesting, I guess that's probably coming from qtxdg. I wonder if qtxdg's `buildInputs` should be `propagatedBuildInputs`, not really sure.
