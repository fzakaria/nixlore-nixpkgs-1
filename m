From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 86Box: Add optional wayland support
Date: Mon, 15 Jul 2024 18:51:59 +0000
Message-ID: <324217.rc1678260651@nixpkgs.nixlore.dev>
In-Reply-To: <324217.rc1676063355@nixpkgs.nixlore.dev>
References: <324217@nixpkgs.nixlore.dev> <324217.rc1676063355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324217#discussion_r1678260651
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -43,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
>      pkg-config
>      makeWrapper
>      qt5.wrapQtAppsHook
> -  ];
> +  ] ++ lib.optional enableWayland extra-cmake-modules;

No docs but it's good to enable it when possible
