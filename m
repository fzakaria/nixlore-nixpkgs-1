From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Mon, 23 Dec 2024 05:01:26 +0000
Message-ID: <367113.rc1895250152@nixpkgs.nixlore.dev>
In-Reply-To: <367113.patch.b74a56e2acce@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev> <367113.patch.b74a56e2acce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#discussion_r1895250152
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-qtutils/package.nix b/pkgs/by-name/hy/hyprland-qtutils/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    hyprutils
> +    qt6.qtbase
> +    qt6.qtsvg
> +    qt6.qtwayland
> +    aquamarine
> +    hyprlang
> +    hyprcursor
> +    hyprgraphics

```suggestion
    aquamarine
    hyprcursor
    hyprgraphics
    hyprlang
    hyprutils
    qt6.qtbase
    qt6.qtsvg
    qt6.qtwayland
```
