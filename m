From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.0 -> 1.3.1
Date: Tue, 24 Sep 2024 08:50:53 +0000
Message-ID: <343904.rc1772933366@nixpkgs.nixlore.dev>
In-Reply-To: <343904.rc1772929463@nixpkgs.nixlore.dev>
References: <343904@nixpkgs.nixlore.dev> <343904.rc1772929463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343904#discussion_r1772933366
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -200,7 +200,6 @@ flutter316.buildFlutterApplication rec {
>      mkdir -p $out/share/polkit-1/actions $out/share/icons/hicolor/{256x256,scalable}/apps
>      cp ../res/128x128@2x.png $out/share/icons/hicolor/256x256/apps/rustdesk.png
>      cp ../res/scalable.svg $out/share/icons/hicolor/scalable/apps/rustdesk.svg
> -    cp ../res/com.rustdesk.RustDesk.policy $out/share/polkit-1/actions/

The logic got replaced. [They stopped shipping it as well](https://github.com/rustdesk/rustdesk/pull/9383/files#diff-b70bfb027a8ef3ec4ab07a53a3b8ba83e63334ba3ce5ca6d9d773900ed452e5e)
