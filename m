From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland-qt-support: init at 0.1.0; hyprpolkitagent: add missing hyprland-qt-support dependency; hyprsysteminfo: init at 0.1.3
Date: Tue, 28 Jan 2025 19:11:40 +0000
Message-ID: <377603.rc1932721917@nixpkgs.nixlore.dev>
In-Reply-To: <377603.rc1932718309@nixpkgs.nixlore.dev>
References: <377603@nixpkgs.nixlore.dev> <377603.rc1932718309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377603#discussion_r1932721917
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-qt-support/package.nix b/pkgs/by-name/hy/hyprland-qt-support/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "INSTALL_QML_PREFIX" qt6.qtbase.qtQmlPrefix)
> +  ];
> +
> +  meta = {
> +    description = "hyprland-qt-support";

Sorry, didn't double check all the information too closely. Just copy pastad
