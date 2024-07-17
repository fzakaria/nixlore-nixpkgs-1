From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-langservers-extracted:_avoid_vscodium_ru?= =?utf-8?q?ntime_dependencies_by_=E2=80=A6?=
Date: Wed, 17 Jul 2024 15:17:57 +0000
Message-ID: <326571.rc1681244910@nixpkgs.nixlore.dev>
In-Reply-To: <326571.rc1680927647@nixpkgs.nixlore.dev>
References: <326571@nixpkgs.nixlore.dev> <326571.rc1680927647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326571#discussion_r1681244910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix b/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
> @@ -1,24 +1,31 @@
> [...]
> +
>    buildPhase =
>      let
>        extensions =
>          if stdenv.isDarwin
> -        then "${vscodium}/Applications/VSCodium.app/Contents/Resources/app/extensions"
> -        else "${vscodium}/lib/vscode/resources/app/extensions";
> +        then "../Contents/Resources/app/extensions"

Nice! Thanks!
