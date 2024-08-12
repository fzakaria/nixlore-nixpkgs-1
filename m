From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Mon, 12 Aug 2024 12:55:30 +0000
Message-ID: <333700.rc1713717072@nixpkgs.nixlore.dev>
In-Reply-To: <333700.rc1712765402@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev> <333700.rc1712765402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#discussion_r1713717072
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libxcb
> +    qt5.qtwebengine
> +  ];
> +  nativeBuildInputs = [
> +    qt5.wrapQtAppsHook
> +    qt5.qmake
> +  ];
> +

Interesting. Usually it indicates we should fill the `buildInputs` and `nativeBuildInputs` with more accurate packages.

But let's not go down that rabbit hole for now.
