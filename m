From: "merspieler" <merspieler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Seadrive
Date: Tue, 23 Apr 2024 12:48:55 +0000
Message-ID: <303872.rc1576197612@nixpkgs.nixlore.dev>
In-Reply-To: <303872.rc1575447396@nixpkgs.nixlore.dev>
References: <303872@nixpkgs.nixlore.dev> <303872.rc1575447396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303872#discussion_r1576197612
X-GitHub-Login: merspieler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-gui/fix_webkit_webengine.patch b/pkgs/by-name/se/seadrive-gui/fix_webkit_webengine.patch
> @@ -0,0 +1,12 @@
> [...]
> +index c952008..f4afb47 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -181,6 +181,7 @@ ENDIF()
> + 
> + SET(USE_QT_LIBRARIES
> +     Core Gui Widgets LinguistTools Network Test
> ++    ${WEBKIT_NAME} ${WEBKIT_WIDGETS_NAME}

okay, then I don't understand what you're talking about exactly... can you please explain?
