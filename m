From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Sat, 26 Apr 2025 00:39:52 +0000
Message-ID: <401584.rc2061079433@nixpkgs.nixlore.dev>
In-Reply-To: <401584.rc2060954472@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.rc2060954472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2061079433
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    kdePackages.qt6ct
> +    kdePackages.qttools
> +    kdePackages.qtgraphs
> +    kdePackages.qtnetworkauth
> +    kdePackages.qtkeychain
> +    kdePackages.qtwebengine
> +    kdePackages.extra-cmake-modules
> +    kdePackages.wrapQtAppsHook

![image](https://github.com/user-attachments/assets/d2be49f8-78ee-4d4d-9740-52a3fb435530)
so it looks like an issue with the envar QT_STYLE_OVERRIDE I had to unset it and run it using this `QT_STYLE_OVERRIDE="" QT_QPA_PLATFORM=wayland ./result/bin/opencloud`
