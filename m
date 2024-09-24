From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.0 -> 1.3.1
Date: Tue, 24 Sep 2024 08:48:23 +0000
Message-ID: <343904.rc1772929463@nixpkgs.nixlore.dev>
In-Reply-To: <343904.patch.7009cf5546a3@nixpkgs.nixlore.dev>
References: <343904@nixpkgs.nixlore.dev> <343904.patch.7009cf5546a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343904#discussion_r1772929463
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -200,7 +200,6 @@ flutter316.buildFlutterApplication rec {
>      mkdir -p $out/share/polkit-1/actions $out/share/icons/hicolor/{256x256,scalable}/apps
>      cp ../res/128x128@2x.png $out/share/icons/hicolor/256x256/apps/rustdesk.png
>      cp ../res/scalable.svg $out/share/icons/hicolor/scalable/apps/rustdesk.svg
> -    cp ../res/com.rustdesk.RustDesk.policy $out/share/polkit-1/actions/

Is this no longer needed or packagers have to provide it? Could you give link to commit/discussion?
