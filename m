From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domination: make deterministic and clean up
Date: Tue, 19 Mar 2024 08:58:58 +0000
Message-ID: <294968.rc1529969816@nixpkgs.nixlore.dev>
In-Reply-To: <294968.rc1520450325@nixpkgs.nixlore.dev>
References: <294968@nixpkgs.nixlore.dev> <294968.rc1520450325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294968#discussion_r1529969816
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/domination/default.nix b/pkgs/games/domination/default.nix
> @@ -52,37 +53,37 @@ in stdenv.mkDerivation {
> [...]
> -    desktopItem
> -    editorDesktopItem
> -  ];
> -
>    installPhase = ''
>      runHook preInstall
> +
> +    pushd build/game

Please do, I agree with @bjornfor
