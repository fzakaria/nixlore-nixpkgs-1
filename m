From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: darwin build, add maintainer
Date: Mon, 10 Jun 2024 18:57:52 +0000
Message-ID: <318047.rc1633702971@nixpkgs.nixlore.dev>
In-Reply-To: <318047.patch.fc7e5a2b819f@nixpkgs.nixlore.dev>
References: <318047@nixpkgs.nixlore.dev> <318047.patch.fc7e5a2b819f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318047#discussion_r1633702971
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/julius/darwin-fixes.patch b/pkgs/games/julius/darwin-fixes.patch
> @@ -0,0 +1,55 @@
> [...]
> +     # setting variables that will populate Info.plist
> +     set(MACOSX_BUNDLE_GUI_IDENTIFIER "com.github.bvschaik.julius")
> +     set(MACOSX_BUNDLE_BUNDLE_NAME ${USER_FRIENDLY_NAME})
> +-    set(CMAKE_OSX_DEPLOYMENT_TARGET "10.10" CACHE STRING "Minimum OS X deployment version" FORCE)
> ++    set(CMAKE_OSX_DEPLOYMENT_TARGET "11.00" CACHE STRING "Minimum OS X deployment version" FORCE)
> +     set(MACOSX_BUNDLE_ICON_FILE "julius.icns")
> +     set(MACOSX_BUNDLE_BUNDLE_VERSION
> +         "${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}.${PROJECT_VERSION_PATCH}${VERSION_REVISION}")

```suggestion
```
Is this needed? this just sets the minimum deployment target.
