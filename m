From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Fri, 25 Apr 2025 22:32:59 +0000
Message-ID: <401584.rc2060966015@nixpkgs.nixlore.dev>
In-Reply-To: <401584.rc2060954472@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.rc2060954472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2060966015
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

the thing of having those in the nativeBuildInputs is that for some reason when they are along with cmake in the same Input, cmake seems to fail to found its dir
![image](https://github.com/user-attachments/assets/9f8d42c4-ee74-4666-9aad-c6b6bb11a694)
