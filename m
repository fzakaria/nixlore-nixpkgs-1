From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mudlet: Fix build on darwin
Date: Thu, 18 Jan 2024 14:59:44 +0000
Message-ID: <281657.rc1457567988@nixpkgs.nixlore.dev>
In-Reply-To: <281657.rc1456982068@nixpkgs.nixlore.dev>
References: <281657@nixpkgs.nixlore.dev> <281657.rc1456982068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281657#discussion_r1457567988
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/darwin-AppKit.patch b/pkgs/games/mudlet/darwin-AppKit.patch
> @@ -0,0 +1,14 @@
> +diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
> +index 5b82401..2706722 100644
> +--- a/src/CMakeLists.txt
> ++++ b/src/CMakeLists.txt
> +@@ -528,6 +528,8 @@ if(APPLE)
> +     target_link_libraries(mudlet cocoa-qt-glue "-framework AppKit")

https://github.com/Mudlet/Mudlet/pull/7089 is merged, and i updated the patch here to match the one i submitted upstream.
