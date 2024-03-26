From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Tue, 26 Mar 2024 14:32:33 +0000
Message-ID: <276937.rc1539373614@nixpkgs.nixlore.dev>
In-Reply-To: <276937.rc1539218692@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev> <276937.rc1539218692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#discussion_r1539373614
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buttermanager/package.nix b/pkgs/by-name/bu/buttermanager/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    setuptools
> +  ];
> +
> +  nativeBuildInputs = [ wrapGAppsHook qt5.wrapQtAppsHook ];
> +
> +  qtWrapperArgs = [
> +    "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins/platforms"
> +  ];

Yeah works for me on NixOS + xmonad without it as well now, maybe version bump in the middle of this PR fixed it
