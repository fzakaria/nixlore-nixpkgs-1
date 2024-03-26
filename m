From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Tue, 26 Mar 2024 13:22:03 +0000
Message-ID: <276937.rc1539218692@nixpkgs.nixlore.dev>
In-Reply-To: <276937.patch.dfb3450e0286@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev> <276937.patch.dfb3450e0286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#discussion_r1539218692
X-GitHub-Login: eclairevoyant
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

I tested on Arch and didn't seem to need this. Can you double-check if you still need this on your end?
