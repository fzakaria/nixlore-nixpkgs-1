From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Wed, 26 Feb 2025 19:34:16 +0000
Message-ID: <384740.rc1972263942@nixpkgs.nixlore.dev>
In-Reply-To: <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1972263942
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    qt6.qt3d
> +    qt6.qtbase
> +    qt6.qtwayland
> +    xorg.libX11
> +    xorg.libxcb
> +    xorg.xcbutilimage
> +    xorg.xcbutilkeysyms
> +    xorg.xcbutilrenderutil

```suggestion
    gtk3
    qt6.qt3d
    qt6.qtwayland
```

How did you come up with this list of libraries? Most of them don't seem to have any use. The package still builds and runs without them.
