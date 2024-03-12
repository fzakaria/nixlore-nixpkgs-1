From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domination: make deterministic and clean up
Date: Tue, 12 Mar 2024 07:17:29 +0000
Message-ID: <294968.rc1520961293@nixpkgs.nixlore.dev>
In-Reply-To: <294968.rc1520450325@nixpkgs.nixlore.dev>
References: <294968@nixpkgs.nixlore.dev> <294968.rc1520450325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294968#discussion_r1520961293
X-GitHub-Login: bjornfor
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

It's a weak recommendation from my side :-) I'm not maintaining this code, so my opinion doesn't matter as much as the ones who do (maintain it).
