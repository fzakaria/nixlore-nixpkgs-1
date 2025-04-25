From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Fri, 25 Apr 2025 22:34:23 +0000
Message-ID: <401584.rc2060966890@nixpkgs.nixlore.dev>
In-Reply-To: <401584.rc2060954472@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.rc2060954472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2060966890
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

and I found a new issue
![image](https://github.com/user-attachments/assets/1a04e7f3-60f9-44cb-8f84-0697037da8f1)
now it's compalining about QtQuickControls but I can't seem to find qqc2 on nixpkgs
