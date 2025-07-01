From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxwitness-client: init at 6.0.3.40736
Date: Tue, 01 Jul 2025 19:06:06 +0000
Message-ID: <421568.rc2178350697@nixpkgs.nixlore.dev>
In-Reply-To: <421568.patch.c7526f423c8b@nixpkgs.nixlore.dev>
References: <421568@nixpkgs.nixlore.dev> <421568.patch.c7526f423c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421568#discussion_r2178350697
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nx/nxwitness-client/package.nix b/pkgs/by-name/nx/nxwitness-client/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    qt6Packages.qtwebview
> +    wayland
> +    xorg.libxcb
> +    xorg.libxkbfile
> +    xorg.xcbutilimage
> +    xorg.xcbutilkeysyms
> +    xorg.xcbutilrenderutil
> +    xorg.xcbutilwm

```suggestion
    libxcb
    libxkbfile
    xcbutilimage
    xcbutilkeysyms
    xcbutilrenderutil
    xcbutilwm
```
X libs are available at top-level inside package recipes
