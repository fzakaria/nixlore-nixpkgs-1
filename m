From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Update LXQt to version 2.1.0
Date: Thu, 07 Nov 2024 13:37:54 +0000
Message-ID: <354205.rc1832696307@nixpkgs.nixlore.dev>
In-Reply-To: <354205.patch.081c63905b49@nixpkgs.nixlore.dev>
References: <354205@nixpkgs.nixlore.dev> <354205.patch.081c63905b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354205#discussion_r1832696307
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix b/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    lxqt-build-tools
> +    pkg-config
> +    qttools
> +    wrapQtAppsHook

lxqt-wayland-session seems to be just a collection of configurations. Does it include any Qt programs?
