From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Fri, 29 Dec 2023 11:52:04 +0000
Message-ID: <277459.rc1438170213@nixpkgs.nixlore.dev>
In-Reply-To: <277459.r1798854184@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.r1798854184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1438170213
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/treedome/default.nix b/pkgs/applications/misc/treedome/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +    ls -al
> +    substituteInPlace ./tauri.conf.json --replace '"distDir": "../dist",' '"distDir": "dist",'
> +    substituteInPlace ./tauri.conf.json --replace '"beforeBuildCommand": "yarn run build",' '"beforeBuildCommand": "",'
> +  '';
> +
> +  nativeBuildInputs = [ cmake pkg-config cargo-tauri wrapGAppsHook ];
> +  buildInputs = [ dbus openssl freetype libsoup gtk3 webkitgtk gsettings-desktop-schemas sqlite ];

One item per line, please.
