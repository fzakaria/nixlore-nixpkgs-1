From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.6.1 -> 6.6.2
Date: Wed, 14 Feb 2024 19:58:21 +0000
Message-ID: <288842.rc1489991547@nixpkgs.nixlore.dev>
In-Reply-To: <288842.patch.3d538ec73caf@nixpkgs.nixlore.dev>
References: <288842@nixpkgs.nixlore.dev> <288842.patch.3d538ec73caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288842#discussion_r1489991547
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -134,10 +134,6 @@ qtModule {
>  
>      # Override locales install path so they go to QtWebEngine's $out
>      ../patches/qtwebengine-locales-path.patch
> -
> -    # Cherry-pick libxml 2.12 build fix
> -    # FIXME: remove for 6.7
> -    ../patches/qtwebengine-libxml-2.12.patch

Patch file needs deleted too
